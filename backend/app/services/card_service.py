import uuid
from datetime import datetime
from typing import List, Optional, TypeVar, Generic, Type, Any
from app.models.common import SourcedField
from app.models.trip import TripDocument
from app.repositories.trip_repository import TripRepository
from app.repositories.idempotency_repository import IdempotencyRepository
from app.core.errors import NotFoundError

TDoc = TypeVar("TDoc")
TCreate = TypeVar("TCreate")
TUpdate = TypeVar("TUpdate")
TRepo = TypeVar("TRepo")

class CardService(Generic[TDoc, TCreate, TUpdate, TRepo]):
    def __init__(
        self, 
        doc_class: Type[TDoc],
        repo: TRepo,
        trip_repo: TripRepository = None, 
        idemp_repo: IdempotencyRepository = None
    ):
        self.doc_class = doc_class
        self.repo = repo
        self.trip_repo = trip_repo or TripRepository()
        self.idemp_repo = idemp_repo or IdempotencyRepository()

    def _verify_trip_access(self, user_id: str, trip_id: str) -> TripDocument:
        trip = self.trip_repo.get(trip_id)
        if not trip or trip.userId != user_id or trip.isDeleted:
            raise NotFoundError(f"Trip {trip_id} not found")
        return trip

    def get_card(self, user_id: str, trip_id: str, card_id: str) -> TDoc:
        self._verify_trip_access(user_id, trip_id)
        card = self.repo.get(trip_id, card_id)
        if not card or card.isDeleted:
            raise NotFoundError(f"Card {card_id} not found in trip {trip_id}")
        return card

    def list_cards(self, user_id: str, trip_id: str) -> List[TDoc]:
        self._verify_trip_access(user_id, trip_id)
        return self.repo.list_by_trip(trip_id)

    def create_card(self, user_id: str, trip_id: str, op_id: str, card_in: TCreate) -> TDoc:
        self._verify_trip_access(user_id, trip_id)
        
        if not self.idemp_repo.check_and_set(op_id, user_id):
            pass

        now = datetime.now()
        card_id = str(uuid.uuid4())
        
        # Build document data
        doc_data = {
            "id": card_id,
            "tripId": trip_id,
            "userId": user_id,
            "createdAt": now,
            "updatedAt": now,
        }
        
        # Extract business fields and add metadata
        for field, value in card_in.model_dump(exclude_unset=True).items():
            doc_data[field] = value
            if value is not None:
                doc_data[f"{field}_meta"] = SourcedField(fieldUpdatedAt=now).model_dump()
                
        card = self.doc_class(**doc_data)
        return self.repo.create(trip_id, card)

    def update_card(self, user_id: str, trip_id: str, card_id: str, op_id: str, card_in: TUpdate) -> TDoc:
        self._verify_trip_access(user_id, trip_id)
        
        if not self.idemp_repo.check_and_set(op_id, user_id):
            pass

        card = self.get_card(user_id, trip_id, card_id)
        now = datetime.now()
        
        # Update fields
        for field, value in card_in.model_dump(exclude_unset=True).items():
            setattr(card, field, value)
            if value is not None:
                setattr(card, f"{field}_meta", SourcedField(fieldUpdatedAt=now))
                
        card.updatedAt = now
        return self.repo.update(trip_id, card)

    def delete_card(self, user_id: str, trip_id: str, card_id: str, op_id: str) -> TDoc:
        self._verify_trip_access(user_id, trip_id)
        
        if not self.idemp_repo.check_and_set(op_id, user_id):
            pass

        card = self.get_card(user_id, trip_id, card_id)
        card.updatedAt = datetime.now()
        return self.repo.soft_delete(trip_id, card)
