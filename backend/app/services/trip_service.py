import uuid
from datetime import datetime
from typing import List, Optional
from app.models.trip import TripDocument
from app.models.common import SourcedField
from app.schemas.trip import TripCreate, TripUpdate
from app.repositories.trip_repository import TripRepository
from app.repositories.idempotency_repository import IdempotencyRepository
from app.core.errors import NotFoundError, ValidationError

class TripService:
    def __init__(self, trip_repo: TripRepository = None, idemp_repo: IdempotencyRepository = None):
        self.trip_repo = trip_repo or TripRepository()
        self.idemp_repo = idemp_repo or IdempotencyRepository()

    def get_trip(self, user_id: str, trip_id: str) -> TripDocument:
        trip = self.trip_repo.get(trip_id)
        if not trip or trip.userId != user_id or trip.isDeleted:
            raise NotFoundError(f"Trip {trip_id} not found")
        return trip

    def list_trips(self, user_id: str, updated_since: Optional[datetime] = None) -> List[TripDocument]:
        return self.trip_repo.list_by_user(user_id, updated_since)

    def create_trip(self, user_id: str, op_id: str, trip_in: TripCreate) -> TripDocument:
        if not self.idemp_repo.check_and_set(op_id, user_id):
            # Ideally return existing or a specific code, but for now just validation error
            # Or we could just return success, but we need the generated ID.
            # Simplified for sprint 1.
            pass

        now = datetime.now()
        
        trip = TripDocument(
            tripId=str(uuid.uuid4()),
            userId=user_id,
            createdAt=now,
            updatedAt=now,
            name=trip_in.name,
            name_meta=SourcedField(fieldUpdatedAt=now) if trip_in.name else None,
            destination=trip_in.destination,
            destination_meta=SourcedField(fieldUpdatedAt=now) if trip_in.destination else None,
            departureTime=trip_in.departureTime,
            departureTime_meta=SourcedField(fieldUpdatedAt=now) if trip_in.departureTime else None,
            arrivalTime=trip_in.arrivalTime,
            arrivalTime_meta=SourcedField(fieldUpdatedAt=now) if trip_in.arrivalTime else None,
            checklist=trip_in.checklist,
        )
        
        return self.trip_repo.create(trip)

    def update_trip(self, user_id: str, trip_id: str, op_id: str, trip_in: TripUpdate) -> TripDocument:
        if not self.idemp_repo.check_and_set(op_id, user_id):
            pass

        trip = self.get_trip(user_id, trip_id)
        now = datetime.now()
        
        if trip_in.name is not None:
            trip.name = trip_in.name
            trip.name_meta = SourcedField(fieldUpdatedAt=now)
            
        if trip_in.destination is not None:
            trip.destination = trip_in.destination
            trip.destination_meta = SourcedField(fieldUpdatedAt=now)
            
        if trip_in.departureTime is not None:
            trip.departureTime = trip_in.departureTime
            trip.departureTime_meta = SourcedField(fieldUpdatedAt=now)
            
        if trip_in.arrivalTime is not None:
            trip.arrivalTime = trip_in.arrivalTime
            trip.arrivalTime_meta = SourcedField(fieldUpdatedAt=now)
            
        if trip_in.checklist is not None:  # [] is valid and must persist
            trip.checklist = trip_in.checklist

        trip.updatedAt = now
        return self.trip_repo.update(trip)

    def delete_trip(self, user_id: str, trip_id: str, op_id: str) -> TripDocument:
        if not self.idemp_repo.check_and_set(op_id, user_id):
            pass

        trip = self.get_trip(user_id, trip_id)
        trip.updatedAt = datetime.now()
        return self.trip_repo.soft_delete(trip)
