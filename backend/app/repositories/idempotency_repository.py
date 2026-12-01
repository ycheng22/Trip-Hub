from datetime import datetime
from google.cloud import firestore
from app.repositories.firestore_client import get_db
from app.core.demo import expiry_fields
from app.core.errors import AppError

class IdempotencyRepository:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()
        if self.db:
            self.collection = self.db.collection("idempotency")

    def check_and_set(self, op_id: str, user_id: str) -> bool:
        """Returns True if this is a new operation, False if it was already processed."""
        if not self.db:
            return True
            
        doc_ref = self.collection.document(f"{user_id}_{op_id}")
        
        @firestore.transactional
        def update_in_transaction(transaction, ref):
            snapshot = ref.get(transaction=transaction)
            if snapshot.exists:
                return False
                
            transaction.set(ref, {
                "opId": op_id,
                "userId": user_id,
                "createdAt": datetime.now(),
                **expiry_fields(),
            })
            return True
            
        transaction = self.db.transaction()
        try:
            return update_in_transaction(transaction, doc_ref)
        except Exception:
            return True # Fallback if transaction fails
