from typing import List, Optional
from datetime import datetime
from google.cloud import firestore
from app.models.parking import ParkingDocument
from app.core.demo import expiry_fields
from app.repositories.firestore_client import get_db

class ParkingRepository:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()

    def _get_collection(self, trip_id: str):
        if not self.db:
            return None
        return self.db.collection("trips").document(trip_id).collection("parking")

    def create(self, trip_id: str, parking: ParkingDocument) -> ParkingDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(parking.id)
            doc_ref.set({**parking.model_dump(mode="json"), **expiry_fields()})
        return parking

    def get(self, trip_id: str, parking_id: str) -> Optional[ParkingDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return None
        doc = collection.document(parking_id).get()
        if doc.exists:
            return ParkingDocument(**doc.to_dict())
        return None

    def update(self, trip_id: str, parking: ParkingDocument) -> ParkingDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(parking.id)
            doc_ref.set(parking.model_dump(mode="json"), merge=True)
        return parking

    def soft_delete(self, trip_id: str, parking: ParkingDocument) -> ParkingDocument:
        parking.isDeleted = True
        parking.deletedAt = datetime.now()
        return self.update(trip_id, parking)

    def list_by_trip(self, trip_id: str) -> List[ParkingDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return []
            
        query = collection.where(filter=firestore.FieldFilter("isDeleted", "==", False))
        docs = query.stream()
        return [ParkingDocument(**doc.to_dict()) for doc in docs]
