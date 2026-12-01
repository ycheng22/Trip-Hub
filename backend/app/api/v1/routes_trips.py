from typing import Optional
from datetime import datetime
from fastapi import APIRouter, Depends, Header
from app.api.v1.deps import get_current_uid
from app.schemas.base import ApiResponse, PaginatedResponse
from app.schemas.trip import TripCreate, TripUpdate, TripResponse
from app.services.trip_service import TripService
from app.models.trip import TripDocument

router = APIRouter()

def get_trip_service() -> TripService:
    return TripService()

def to_trip_response(doc: TripDocument) -> TripResponse:
    return TripResponse(**doc.model_dump())

@router.get("/trips", response_model=PaginatedResponse[TripResponse])
def list_trips(
    updatedSince: Optional[datetime] = None,
    uid: str = Depends(get_current_uid),
    service: TripService = Depends(get_trip_service)
):
    docs = service.list_trips(uid, updatedSince)
    # Exclude deleted trips from normal list for the client unless needed for sync
    # Since we are using Drift cache, client might need deleted ones. We'll return them.
    responses = [to_trip_response(doc) for doc in docs]
    return PaginatedResponse(data=responses, count=len(responses))

@router.post("/trips", response_model=ApiResponse[TripResponse])
def create_trip(
    trip_in: TripCreate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: TripService = Depends(get_trip_service)
):
    doc = service.create_trip(uid, x_op_id, trip_in)
    return ApiResponse(data=to_trip_response(doc))

@router.get("/trips/{tripId}", response_model=ApiResponse[TripResponse])
def get_trip(
    tripId: str,
    uid: str = Depends(get_current_uid),
    service: TripService = Depends(get_trip_service)
):
    doc = service.get_trip(uid, tripId)
    return ApiResponse(data=to_trip_response(doc))

@router.patch("/trips/{tripId}", response_model=ApiResponse[TripResponse])
def update_trip(
    tripId: str,
    trip_in: TripUpdate,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: TripService = Depends(get_trip_service)
):
    doc = service.update_trip(uid, tripId, x_op_id, trip_in)
    return ApiResponse(data=to_trip_response(doc))

@router.post("/trips/{tripId}/delete", response_model=ApiResponse[TripResponse])
def delete_trip(
    tripId: str,
    x_op_id: str = Header(..., description="Idempotency key"),
    uid: str = Depends(get_current_uid),
    service: TripService = Depends(get_trip_service)
):
    doc = service.delete_trip(uid, tripId, x_op_id)
    return ApiResponse(data=to_trip_response(doc))
