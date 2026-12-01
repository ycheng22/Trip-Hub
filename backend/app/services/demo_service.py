from google.api_core.exceptions import AlreadyExists

from app.core.demo import expiry_fields
from app.core.errors import AppError
from app.repositories.firestore_client import get_db
from app.services.ai.quota_service import quota_service
from app.services.config_service import config_service
from app.services.demo_trip import build_demo_trip, demo_today, demo_trip_id


class DemoService:
    """Gives each anonymous visitor one private sample trip."""

    def start(self, uid: str) -> tuple[str, bool]:
        """Returns (trip id, whether it was created now). Safe to call on every app start and concurrently."""
        if not config_service.is_demo_enabled:
            raise AppError(status_code=503, code="DEMO_DISABLED", message="The demo is paused right now.")

        db = get_db()
        trip_id = demo_trip_id(uid)
        trip_ref = db.collection("trips").document(trip_id)
        if trip_ref.get().exists:  # also when the visitor deleted it: don't bring it back
            return trip_id, False

        if not quota_service.check_and_increment_demo_seed():
            raise AppError(
                status_code=429, code="DEMO_BUSY", message="The demo is busy today. Please try again tomorrow."
            )

        demo = build_demo_trip(uid, demo_today())
        expiry = expiry_fields()
        batch = db.batch()
        # The trip uses create(), which fails if it exists: of two simultaneous calls exactly one wins.
        # Cards use set(): TTL deletes each document on its own schedule, so some may outlive the trip.
        batch.create(trip_ref, {**demo.trip.model_dump(mode="json"), **expiry})
        for collection, card in demo.cards:
            batch.set(trip_ref.collection(collection).document(card.id), {**card.model_dump(mode="json"), **expiry})
        try:
            batch.commit()
        except AlreadyExists:
            return trip_id, False
        return trip_id, True


demo_service = DemoService()
