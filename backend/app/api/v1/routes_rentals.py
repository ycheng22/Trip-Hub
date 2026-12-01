from typing import Optional
from fastapi import APIRouter, Depends, Header
from app.api.v1.deps import get_current_uid
from app.schemas.base import ApiResponse, PaginatedResponse
from app.schemas.car_rental import CarRentalCreate, CarRentalUpdate, CarRentalResponse
from app.models.car_rental import CarRentalDocument
from app.repositories.car_rental_repository import CarRentalRepository
from app.services.card_service import CardService

router = APIRouter()

def get_car_rental_service() -> CardService:
    repo = CarRentalRepository()
    return CardService(doc_class=CarRentalDocument, repo=repo)

def to_response(doc: CarRentalDocument) -> CarRentalResponse:
    return CarRentalResponse(**doc.model_dump())

@router.get("/trips/{tripId}/rentals", response_model=PaginatedResponse[CarRentalResponse])
def list_rentals(
    tripId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_car_rental_service)
):
    docs = service.list_cards(uid, tripId)
    responses = [to_response(doc) for doc in docs]
    return PaginatedResponse(data=responses, count=len(responses))

@router.post("/trips/{tripId}/rentals", response_model=ApiResponse[CarRentalResponse])
def create_rental(
    tripId: str,
    card_in: CarRentalCreate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_car_rental_service)
):
    doc = service.create_card(uid, tripId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.get("/trips/{tripId}/rentals/{rentalId}", response_model=ApiResponse[CarRentalResponse])
def get_rental(
    tripId: str,
    rentalId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_car_rental_service)
):
    doc = service.get_card(uid, tripId, rentalId)
    return ApiResponse(data=to_response(doc))

@router.patch("/trips/{tripId}/rentals/{rentalId}", response_model=ApiResponse[CarRentalResponse])
def update_rental(
    tripId: str,
    rentalId: str,
    card_in: CarRentalUpdate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_car_rental_service)
):
    doc = service.update_card(uid, tripId, rentalId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.post("/trips/{tripId}/rentals/{rentalId}/delete", response_model=ApiResponse[CarRentalResponse])
def delete_rental(
    tripId: str,
    rentalId: str,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_car_rental_service)
):
    doc = service.delete_card(uid, tripId, rentalId, x_op_id)
    return ApiResponse(data=to_response(doc))
