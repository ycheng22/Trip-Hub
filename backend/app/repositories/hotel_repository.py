from typing import List, Optional
from datetime import datetime
from google.cloud import firestore
from app.models.hotel import HotelDocument
from app.core.demo import expiry_fields
from app.repositories.firestore_client import get_db

class HotelRepository:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()

    def _get_collection(self, trip_id: str):
        if not self.db:
            return None
        return self.db.collection("trips").document(trip_id).collection("hotels")

    def create(self, trip_id: str, hotel: HotelDocument) -> HotelDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(hotel.id)
            doc_ref.set({**hotel.model_dump(mode="json"), **expiry_fields()})
        return hotel

    def get(self, trip_id: str, hotel_id: str) -> Optional[HotelDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return None
        doc = collection.document(hotel_id).get()
        if doc.exists:
            return HotelDocument(**doc.to_dict())
        return None

    def update(self, trip_id: str, hotel: HotelDocument) -> HotelDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(hotel.id)
            doc_ref.set(hotel.model_dump(mode="json"), merge=True)
        return hotel

    def soft_delete(self, trip_id: str, hotel: HotelDocument) -> HotelDocument:
        hotel.isDeleted = True
        hotel.deletedAt = datetime.now()
        return self.update(trip_id, hotel)

    def list_by_trip(self, trip_id: str) -> List[HotelDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return []
            
        query = collection.where(filter=firestore.FieldFilter("isDeleted", "==", False))
        docs = query.stream()
        return [HotelDocument(**doc.to_dict()) for doc in docs]
