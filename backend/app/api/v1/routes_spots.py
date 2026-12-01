from typing import Optional
from fastapi import APIRouter, Depends, Header
from app.api.v1.deps import get_current_uid
from app.schemas.base import ApiResponse, PaginatedResponse
from app.schemas.spot import SpotCreate, SpotUpdate, SpotResponse
from app.models.spot import SpotDocument
from app.repositories.spot_repository import SpotRepository
from app.services.card_service import CardService

router = APIRouter()

def get_spot_service() -> CardService:
    repo = SpotRepository()
    return CardService(doc_class=SpotDocument, repo=repo)

def to_response(doc: SpotDocument) -> SpotResponse:
    return SpotResponse(**doc.model_dump())

@router.get("/trips/{tripId}/spots", response_model=PaginatedResponse[SpotResponse])
def list_spots(
    tripId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_spot_service)
):
    docs = service.list_cards(uid, tripId)
    responses = [to_response(doc) for doc in docs]
    return PaginatedResponse(data=responses, count=len(responses))

@router.post("/trips/{tripId}/spots", response_model=ApiResponse[SpotResponse])
def create_spot(
    tripId: str,
    card_in: SpotCreate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_spot_service)
):
    doc = service.create_card(uid, tripId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.get("/trips/{tripId}/spots/{spotId}", response_model=ApiResponse[SpotResponse])
def get_spot(
    tripId: str,
    spotId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_spot_service)
):
    doc = service.get_card(uid, tripId, spotId)
    return ApiResponse(data=to_response(doc))

@router.patch("/trips/{tripId}/spots/{spotId}", response_model=ApiResponse[SpotResponse])
def update_spot(
    tripId: str,
    spotId: str,
    card_in: SpotUpdate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_spot_service)
):
    doc = service.update_card(uid, tripId, spotId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.post("/trips/{tripId}/spots/{spotId}/delete", response_model=ApiResponse[SpotResponse])
def delete_spot(
    tripId: str,
    spotId: str,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_spot_service)
):
    doc = service.delete_card(uid, tripId, spotId, x_op_id)
    return ApiResponse(data=to_response(doc))
