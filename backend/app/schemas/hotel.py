from typing import Optional
from datetime import datetime
from pydantic import BaseModel
from app.models.common import TimeTriplet
from app.models.enums import CardType

class HotelCreate(BaseModel):
    hotelName: Optional[str] = None
    address: Optional[str] = None
    checkInTime: Optional[TimeTriplet] = None
    checkOutTime: Optional[TimeTriplet] = None
    phone: Optional[str] = None
    confirmationCode: Optional[str] = None
    includesBreakfast: Optional[bool] = None
    includesParking: Optional[bool] = None

class HotelUpdate(BaseModel):
    hotelName: Optional[str] = None
    address: Optional[str] = None
    checkInTime: Optional[TimeTriplet] = None
    checkOutTime: Optional[TimeTriplet] = None
    phone: Optional[str] = None
    confirmationCode: Optional[str] = None
    includesBreakfast: Optional[bool] = None
    includesParking: Optional[bool] = None

class HotelResponse(BaseModel):
    id: str
    tripId: str
    userId: str
    cardType: str = CardType.HOTEL.value
    createdAt: datetime
    updatedAt: datetime
    schemaVersion: int
    isDeleted: bool
    
    hotelName: Optional[str] = None
    address: Optional[str] = None
    checkInTime: Optional[TimeTriplet] = None
    checkOutTime: Optional[TimeTriplet] = None
    phone: Optional[str] = None
    confirmationCode: Optional[str] = None
    includesBreakfast: Optional[bool] = None
    includesParking: Optional[bool] = None
