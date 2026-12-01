from typing import Optional
from datetime import datetime
from pydantic import BaseModel
from app.models.enums import CardType, SpotCategory

class SpotCreate(BaseModel):
    spotName: Optional[str] = None
    address: Optional[str] = None
    category: Optional[SpotCategory] = None
    notes: Optional[str] = None
    hasVisited: Optional[bool] = None

class SpotUpdate(BaseModel):
    spotName: Optional[str] = None
    address: Optional[str] = None
    category: Optional[SpotCategory] = None
    notes: Optional[str] = None
    hasVisited: Optional[bool] = None

class SpotResponse(BaseModel):
    id: str
    tripId: str
    userId: str
    cardType: str = CardType.SPOT.value
    createdAt: datetime
    updatedAt: datetime
    schemaVersion: int
    isDeleted: bool
    
    spotName: Optional[str] = None
    address: Optional[str] = None
    category: Optional[SpotCategory] = None
    notes: Optional[str] = None
    hasVisited: Optional[bool] = None
