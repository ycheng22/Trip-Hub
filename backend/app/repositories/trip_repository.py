from typing import List, Optional
from datetime import datetime
from google.cloud import firestore
from app.models.trip import TripDocument
from app.core.demo import expiry_fields
from app.repositories.firestore_client import get_db

class TripRepository:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()
        if self.db:
            self.collection = self.db.collection("trips")

    def create(self, trip: TripDocument) -> TripDocument:
        if self.db:
            doc_ref = self.collection.document(trip.tripId)
            doc_ref.set({**trip.model_dump(mode="json"), **expiry_fields()})
        return trip

    def get(self, trip_id: str) -> Optional[TripDocument]:
        if not self.db:
            return None
        doc = self.collection.document(trip_id).get()
        if doc.exists:
            return TripDocument(**doc.to_dict())
        return None

    def update(self, trip: TripDocument) -> TripDocument:
        if self.db:
            doc_ref = self.collection.document(trip.tripId)
            doc_ref.set(trip.model_dump(mode="json"), merge=True)
        return trip

    def soft_delete(self, trip: TripDocument) -> TripDocument:
        trip.isDeleted = True
        trip.deletedAt = datetime.now()
        return self.update(trip)

    def list_by_user(self, user_id: str, updated_since: Optional[datetime] = None) -> List[TripDocument]:
        if not self.db:
            return []
            
        query = self.collection.where(filter=firestore.FieldFilter("userId", "==", user_id))
        if updated_since:
            # Need an index for this if we use multiple filters
            query = query.where(filter=firestore.FieldFilter("updatedAt", ">=", updated_since))
            
        docs = query.stream()
        return [TripDocument(**doc.to_dict()) for doc in docs]
