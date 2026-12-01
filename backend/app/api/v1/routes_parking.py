from typing import Optional
from fastapi import APIRouter, Depends, Header
from app.api.v1.deps import get_current_uid
from app.schemas.base import ApiResponse, PaginatedResponse
from app.schemas.parking import ParkingCreate, ParkingUpdate, ParkingResponse
from app.models.parking import ParkingDocument
from app.repositories.parking_repository import ParkingRepository
from app.services.card_service import CardService

router = APIRouter()

def get_parking_service() -> CardService:
    repo = ParkingRepository()
    return CardService(doc_class=ParkingDocument, repo=repo)

def to_response(doc: ParkingDocument) -> ParkingResponse:
    return ParkingResponse(**doc.model_dump())

@router.get("/trips/{tripId}/parking", response_model=PaginatedResponse[ParkingResponse])
def list_parking(
    tripId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_parking_service)
):
    docs = service.list_cards(uid, tripId)
    responses = [to_response(doc) for doc in docs]
    return PaginatedResponse(data=responses, count=len(responses))

@router.post("/trips/{tripId}/parking", response_model=ApiResponse[ParkingResponse])
def create_parking(
    tripId: str,
    card_in: ParkingCreate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_parking_service)
):
    doc = service.create_card(uid, tripId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.get("/trips/{tripId}/parking/{parkingId}", response_model=ApiResponse[ParkingResponse])
def get_parking(
    tripId: str,
    parkingId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_parking_service)
):
    doc = service.get_card(uid, tripId, parkingId)
    return ApiResponse(data=to_response(doc))

@router.patch("/trips/{tripId}/parking/{parkingId}", response_model=ApiResponse[ParkingResponse])
def update_parking(
    tripId: str,
    parkingId: str,
    card_in: ParkingUpdate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_parking_service)
):
    doc = service.update_card(uid, tripId, parkingId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.post("/trips/{tripId}/parking/{parkingId}/delete", response_model=ApiResponse[ParkingResponse])
def delete_parking(
    tripId: str,
    parkingId: str,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_parking_service)
):
    doc = service.delete_card(uid, tripId, parkingId, x_op_id)
    return ApiResponse(data=to_response(doc))
