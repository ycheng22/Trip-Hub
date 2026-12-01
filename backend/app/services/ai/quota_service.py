import datetime
from google.cloud import firestore
from app.core.config import settings
from app.core.demo import expiry_fields
from app.repositories.firestore_client import get_db

class QuotaService:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()
        self.limit = settings.max_ai_calls_per_user_per_day

    def _get_doc_ref(self, uid: str) -> firestore.DocumentReference:
        today = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%d")
        return self.db.collection("usage").document(uid).collection("daily").document(today)

    def check_and_increment_quota(self, uid: str) -> bool:
        return self._consume(uid, self.limit)

    def check_and_increment_demo_quota(self, uid: str) -> bool:
        """Demo visitors: a small per-uid cap plus a cap shared by all demo visitors."""
        return self._consume(uid, settings.demo_ai_calls_per_user_per_day, demo=True)

    def _consume(self, uid: str, user_limit: int, demo: bool = False) -> bool:
        """Counts one AI call against the user, everyone together and (for demo visitors) the demo pool.
        Only the per-user count can be refunded: a failed AI call costs money too."""
        user_ref = self._get_doc_ref(uid)
        total_ref = self._get_doc_ref("_all")
        demo_ref = self._get_doc_ref("_demo")
        expiry = expiry_fields()

        @firestore.transactional
        def run(transaction):
            def count(ref, field):
                return (ref.get(transaction=transaction).to_dict() or {}).get(field, 0)

            user = count(user_ref, "geminiCalls")
            total = count(total_ref, "aiCalls")
            demo_total = count(demo_ref, "aiCalls") if demo else 0
            if user >= user_limit or total >= settings.max_ai_calls_per_day:
                return False
            if demo and demo_total >= settings.demo_ai_calls_per_day:
                return False
            transaction.set(user_ref, {"geminiCalls": user + 1, **expiry}, merge=True)
            transaction.set(total_ref, {"aiCalls": total + 1}, merge=True)
            if demo:
                transaction.set(demo_ref, {"aiCalls": demo_total + 1}, merge=True)
            return True

        return run(self.db.transaction())

    def check_and_increment_demo_seed(self) -> bool:
        ref = self._get_doc_ref("_demo")

        @firestore.transactional
        def run(transaction):
            total = (ref.get(transaction=transaction).to_dict() or {}).get("seeds", 0)
            if total >= settings.demo_seeds_per_day:
                return False
            transaction.set(ref, {"seeds": total + 1}, merge=True)
            return True

        return run(self.db.transaction())

    def rollback_quota(self, uid: str):
        doc_ref = self._get_doc_ref(uid)
        doc_ref.update({"geminiCalls": firestore.Increment(-1)})

quota_service = QuotaService()
