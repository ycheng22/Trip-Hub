from typing import List, Optional
from datetime import datetime
from google.cloud import firestore
from app.models.car_rental import CarRentalDocument
from app.core.demo import expiry_fields
from app.repositories.firestore_client import get_db

class CarRentalRepository:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()

    def _get_collection(self, trip_id: str):
        if not self.db:
            return None
        return self.db.collection("trips").document(trip_id).collection("rentals")

    def create(self, trip_id: str, car_rental: CarRentalDocument) -> CarRentalDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(car_rental.id)
            doc_ref.set({**car_rental.model_dump(mode="json"), **expiry_fields()})
        return car_rental

    def get(self, trip_id: str, car_rental_id: str) -> Optional[CarRentalDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return None
        doc = collection.document(car_rental_id).get()
        if doc.exists:
            return CarRentalDocument(**doc.to_dict())
        return None

    def update(self, trip_id: str, car_rental: CarRentalDocument) -> CarRentalDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(car_rental.id)
            doc_ref.set(car_rental.model_dump(mode="json"), merge=True)
        return car_rental

    def soft_delete(self, trip_id: str, car_rental: CarRentalDocument) -> CarRentalDocument:
        car_rental.isDeleted = True
        car_rental.deletedAt = datetime.now()
        return self.update(trip_id, car_rental)

    def list_by_trip(self, trip_id: str) -> List[CarRentalDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return []
            
        query = collection.where(filter=firestore.FieldFilter("isDeleted", "==", False))
        docs = query.stream()
        return [CarRentalDocument(**doc.to_dict()) for doc in docs]
