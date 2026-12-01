from typing import Optional
from fastapi import APIRouter, Depends, Header
from app.api.v1.deps import get_current_uid
from app.schemas.base import ApiResponse, PaginatedResponse
from app.schemas.flight import FlightSegmentCreate, FlightSegmentUpdate, FlightSegmentResponse
from app.models.flight import FlightSegmentDocument
from app.repositories.flight_repository import FlightRepository
from app.services.card_service import CardService

router = APIRouter()

def get_flight_service() -> CardService:
    repo = FlightRepository()
    return CardService(doc_class=FlightSegmentDocument, repo=repo)

def to_response(doc: FlightSegmentDocument) -> FlightSegmentResponse:
    return FlightSegmentResponse(**doc.model_dump())

@router.get("/trips/{tripId}/flights", response_model=PaginatedResponse[FlightSegmentResponse])
def list_flights(
    tripId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_flight_service)
):
    docs = service.list_cards(uid, tripId)
    responses = [to_response(doc) for doc in docs]
    return PaginatedResponse(data=responses, count=len(responses))

@router.post("/trips/{tripId}/flights", response_model=ApiResponse[FlightSegmentResponse])
def create_flight(
    tripId: str,
    card_in: FlightSegmentCreate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_flight_service)
):
    doc = service.create_card(uid, tripId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.get("/trips/{tripId}/flights/{flightId}", response_model=ApiResponse[FlightSegmentResponse])
def get_flight(
    tripId: str,
    flightId: str,
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_flight_service)
):
    doc = service.get_card(uid, tripId, flightId)
    return ApiResponse(data=to_response(doc))

@router.patch("/trips/{tripId}/flights/{flightId}", response_model=ApiResponse[FlightSegmentResponse])
def update_flight(
    tripId: str,
    flightId: str,
    card_in: FlightSegmentUpdate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_flight_service)
):
    doc = service.update_card(uid, tripId, flightId, x_op_id, card_in)
    return ApiResponse(data=to_response(doc))

@router.post("/trips/{tripId}/flights/{flightId}/delete", response_model=ApiResponse[FlightSegmentResponse])
def delete_flight(
    tripId: str,
    flightId: str,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: CardService = Depends(get_flight_service)
):
    doc = service.delete_card(uid, tripId, flightId, x_op_id)
    return ApiResponse(data=to_response(doc))
