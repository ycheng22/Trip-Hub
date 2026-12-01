from typing import Optional
from datetime import datetime
from pydantic import BaseModel
from app.models.common import TimeTriplet
from app.models.enums import CardType

class CarRentalCreate(BaseModel):
    company: Optional[str] = None
    confirmationCode: Optional[str] = None
    pickupTime: Optional[TimeTriplet] = None
    pickupAddress: Optional[str] = None
    returnTime: Optional[TimeTriplet] = None
    returnAddress: Optional[str] = None
    carType: Optional[str] = None
    isAirportLocation: Optional[bool] = None
    phone: Optional[str] = None

class CarRentalUpdate(BaseModel):
    company: Optional[str] = None
    confirmationCode: Optional[str] = None
    pickupTime: Optional[TimeTriplet] = None
    pickupAddress: Optional[str] = None
    returnTime: Optional[TimeTriplet] = None
    returnAddress: Optional[str] = None
    carType: Optional[str] = None
    isAirportLocation: Optional[bool] = None
    phone: Optional[str] = None

class CarRentalResponse(BaseModel):
    id: str
    tripId: str
    userId: str
    cardType: str = CardType.CAR_RENTAL.value
    createdAt: datetime
    updatedAt: datetime
    schemaVersion: int
    isDeleted: bool
    
    company: Optional[str] = None
    confirmationCode: Optional[str] = None
    pickupTime: Optional[TimeTriplet] = None
    pickupAddress: Optional[str] = None
    returnTime: Optional[TimeTriplet] = None
    returnAddress: Optional[str] = None
    carType: Optional[str] = None
    isAirportLocation: Optional[bool] = None
    phone: Optional[str] = None
