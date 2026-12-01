from typing import Optional
from datetime import datetime
from pydantic import BaseModel
from app.models.common import TimeTriplet
from app.models.enums import CardType, ShuttleFrequency

class ParkingCreate(BaseModel):
    lotName: Optional[str] = None
    address: Optional[str] = None
    spotNumber: Optional[str] = None
    landmark: Optional[str] = None
    entryTime: Optional[TimeTriplet] = None
    exitTime: Optional[TimeTriplet] = None
    dailyRate: Optional[float] = None
    hasShuttle: Optional[bool] = None
    shuttleFrequency: Optional[ShuttleFrequency] = None
    needsPhoneReservation: Optional[bool] = None
    shuttlePhone: Optional[str] = None

class ParkingUpdate(BaseModel):
    lotName: Optional[str] = None
    address: Optional[str] = None
    spotNumber: Optional[str] = None
    landmark: Optional[str] = None
    entryTime: Optional[TimeTriplet] = None
    exitTime: Optional[TimeTriplet] = None
    dailyRate: Optional[float] = None
    hasShuttle: Optional[bool] = None
    shuttleFrequency: Optional[ShuttleFrequency] = None
    needsPhoneReservation: Optional[bool] = None
    shuttlePhone: Optional[str] = None

class ParkingResponse(BaseModel):
    id: str
    tripId: str
    userId: str
    cardType: str = CardType.PARKING.value
    createdAt: datetime
    updatedAt: datetime
    schemaVersion: int
    isDeleted: bool
    
    lotName: Optional[str] = None
    address: Optional[str] = None
    spotNumber: Optional[str] = None
    landmark: Optional[str] = None
    entryTime: Optional[TimeTriplet] = None
    exitTime: Optional[TimeTriplet] = None
    dailyRate: Optional[float] = None
    hasShuttle: Optional[bool] = None
    shuttleFrequency: Optional[ShuttleFrequency] = None
    needsPhoneReservation: Optional[bool] = None
    shuttlePhone: Optional[str] = None
