from fastapi import APIRouter, Depends
from pydantic import BaseModel

from app.api.v1.deps import require_demo_uid
from app.schemas.base import ApiResponse
from app.services.demo_service import demo_service

router = APIRouter()


class DemoStartResponse(BaseModel):
    tripId: str
    created: bool


@router.post("/demo/start", response_model=ApiResponse[DemoStartResponse])
def start_demo(uid: str = Depends(require_demo_uid)):
    trip_id, created = demo_service.start(uid)
    return ApiResponse(data=DemoStartResponse(tripId=trip_id, created=created))
