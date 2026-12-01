from typing import Optional
from fastapi import APIRouter, Depends, Header
from app.api.v1.deps import get_current_uid
from app.schemas.base import ApiResponse, PaginatedResponse
from app.schemas.hotel import HotelCreate, HotelUpdate, HotelResponse
from app.models.hotel import HotelDocument
from app.repositories.hotel_repository import HotelRepository
from app.services.card_service import CardService

router = APIRouter()

def get_hotel_service() -> CardService:
    repo = HotelRepository()
    return CardService(doc_class=HotelDocument, repo=repo)

def to_response(doc: HotelDocument) -> HotelResponse:
    return HotelResponse(**doc.model_dump())

@router.get("/trips/{tripId}/hotels", response_model=PaginatedResponse[HotelResponse])
def list_hotels(
    tripId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_hotel_service)
):
    docs = service.list_cards(uid, tripId)
    responses = [to_response(doc) for doc in docs]
    return PaginatedResponse(data=responses, count=len(responses))

@router.post("/trips/{tripId}/hotels", response_model=ApiResponse[HotelResponse])
def create_hotel(
    tripId: str,
    card_in: HotelCreate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_hotel_service)
):
    doc = service.create_card(uid, tripId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.get("/trips/{tripId}/hotels/{hotelId}", response_model=ApiResponse[HotelResponse])
def get_hotel(
    tripId: str,
    hotelId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_hotel_service)
):
    doc = service.get_card(uid, tripId, hotelId)
    return ApiResponse(data=to_response(doc))

@router.patch("/trips/{tripId}/hotels/{hotelId}", response_model=ApiResponse[HotelResponse])
def update_hotel(
    tripId: str,
    hotelId: str,
    card_in: HotelUpdate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_hotel_service)
):
    doc = service.update_card(uid, tripId, hotelId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.post("/trips/{tripId}/hotels/{hotelId}/delete", response_model=ApiResponse[HotelResponse])
def delete_hotel(
    tripId: str,
    hotelId: str,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_hotel_service)
):
    doc = service.delete_card(uid, tripId, hotelId, x_op_id)
    return ApiResponse(data=to_response(doc))
