from typing import List, Optional
from datetime import datetime
from google.cloud import firestore
from app.models.flight import FlightSegmentDocument
from app.core.demo import expiry_fields
from app.repositories.firestore_client import get_db

class FlightRepository:
    def __init__(self, db: firestore.Client = None):
        self.db = db or get_db()

    def _get_collection(self, trip_id: str):
        if not self.db:
            return None
        return self.db.collection("trips").document(trip_id).collection("flights")

    def create(self, trip_id: str, flight: FlightSegmentDocument) -> FlightSegmentDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(flight.id)
            doc_ref.set({**flight.model_dump(mode="json"), **expiry_fields()})
        return flight

    def get(self, trip_id: str, flight_id: str) -> Optional[FlightSegmentDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return None
        doc = collection.document(flight_id).get()
        if doc.exists:
            return FlightSegmentDocument(**doc.to_dict())
        return None

    def update(self, trip_id: str, flight: FlightSegmentDocument) -> FlightSegmentDocument:
        collection = self._get_collection(trip_id)
        if collection:
            doc_ref = collection.document(flight.id)
            doc_ref.set(flight.model_dump(mode="json"), merge=True)
        return flight

    def soft_delete(self, trip_id: str, flight: FlightSegmentDocument) -> FlightSegmentDocument:
        flight.isDeleted = True
        flight.deletedAt = datetime.now()
        return self.update(trip_id, flight)

    def list_by_trip(self, trip_id: str) -> List[FlightSegmentDocument]:
        collection = self._get_collection(trip_id)
        if not collection:
            return []
            
        query = collection.where(filter=firestore.FieldFilter("isDeleted", "==", False))
        docs = query.stream()
        return [FlightSegmentDocument(**doc.to_dict()) for doc in docs]
