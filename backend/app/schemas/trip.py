from typing import List, Optional
from datetime import datetime
from pydantic import BaseModel, Field
from app.models.common import MAX_CHECKLIST_ITEMS, ChecklistItem, TimeTriplet
from app.models.enums import CardType

class TripCreate(BaseModel):
    name: Optional[str] = None
    destination: Optional[str] = None
    departureTime: Optional[TimeTriplet] = None
    arrivalTime: Optional[TimeTriplet] = None
    checklist: Optional[List[ChecklistItem]] = Field(default=None, max_length=MAX_CHECKLIST_ITEMS)

class TripUpdate(BaseModel):
    name: Optional[str] = None
    destination: Optional[str] = None
    departureTime: Optional[TimeTriplet] = None
    arrivalTime: Optional[TimeTriplet] = None
    checklist: Optional[List[ChecklistItem]] = Field(default=None, max_length=MAX_CHECKLIST_ITEMS)

class TripResponse(BaseModel):
    tripId: str
    userId: str
    cardType: str = CardType.TRIP.value
    createdAt: datetime
    updatedAt: datetime
    schemaVersion: int
    isDeleted: bool
    
    name: Optional[str] = None
    destination: Optional[str] = None
    departureTime: Optional[TimeTriplet] = None
    arrivalTime: Optional[TimeTriplet] = None
    checklist: Optional[List[ChecklistItem]] = Field(default=None, max_length=MAX_CHECKLIST_ITEMS)
