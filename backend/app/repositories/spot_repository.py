from typing import List, Optional
from datetime import datetime
from google.cloud import firestore
from app.models.spot import SpotDocument
from app.core.demo import expiry_fields
from app.repositories.firestore_client import get_db

class SpotRepository:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()

    def _get_collection(self, trip_id: str):
        if not self.db:
            return None
        return self.db.collection("trips").document(trip_id).collection("spots")

    def create(self, trip_id: str, spot: SpotDocument) -> SpotDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(spot.id)
            doc_ref.set({**spot.model_dump(mode="json"), **expiry_fields()})
        return spot

    def get(self, trip_id: str, spot_id: str) -> Optional[SpotDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return None
        doc = collection.document(spot_id).get()
        if doc.exists:
            return SpotDocument(**doc.to_dict())
        return None

    def update(self, trip_id: str, spot: SpotDocument) -> SpotDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(spot.id)
            doc_ref.set(spot.model_dump(mode="json"), merge=True)
        return spot

    def soft_delete(self, trip_id: str, spot: SpotDocument) -> SpotDocument:
        spot.isDeleted = True
        spot.deletedAt = datetime.now()
        return self.update(trip_id, spot)

    def list_by_trip(self, trip_id: str) -> List[SpotDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return []
            
        query = collection.where(filter=firestore.FieldFilter("isDeleted", "==", False))
        docs = query.stream()
        return [SpotDocument(**doc.to_dict()) for doc in docs]
