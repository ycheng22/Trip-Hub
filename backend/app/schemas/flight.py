from typing import Optional, List
from datetime import datetime
from pydantic import BaseModel
from app.models.common import TimeTriplet
from app.models.enums import CardType, FlightDirection

class FlightSegmentCreate(BaseModel):
    direction: Optional[FlightDirection] = None
    airline: Optional[str] = None
    flightNumber: Optional[str] = None
    confirmationCode: Optional[str] = None
    departureAirport: Optional[str] = None
    terminal: Optional[str] = None
    gate: Optional[str] = None
    scheduledDeparture: Optional[TimeTriplet] = None
    arrivalAirport: Optional[str] = None
    scheduledArrival: Optional[TimeTriplet] = None
    seat: Optional[str] = None
    boardingGroup: Optional[str] = None
    hasCheckedBag: Optional[bool] = None
    passengerNames: Optional[List[str]] = None

class FlightSegmentUpdate(BaseModel):
    direction: Optional[FlightDirection] = None
    airline: Optional[str] = None
    flightNumber: Optional[str] = None
    confirmationCode: Optional[str] = None
    departureAirport: Optional[str] = None
    terminal: Optional[str] = None
    gate: Optional[str] = None
    scheduledDeparture: Optional[TimeTriplet] = None
    arrivalAirport: Optional[str] = None
    scheduledArrival: Optional[TimeTriplet] = None
    seat: Optional[str] = None
    boardingGroup: Optional[str] = None
    hasCheckedBag: Optional[bool] = None
    passengerNames: Optional[List[str]] = None

class FlightSegmentResponse(BaseModel):
    id: str
    tripId: str
    userId: str
    cardType: str = CardType.FLIGHT.value
    createdAt: datetime
    updatedAt: datetime
    schemaVersion: int
    isDeleted: bool
    
    direction: Optional[FlightDirection] = None
    airline: Optional[str] = None
    flightNumber: Optional[str] = None
    confirmationCode: Optional[str] = None
    departureAirport: Optional[str] = None
    terminal: Optional[str] = None
    gate: Optional[str] = None
    scheduledDeparture: Optional[TimeTriplet] = None
    arrivalAirport: Optional[str] = None
    scheduledArrival: Optional[TimeTriplet] = None
    seat: Optional[str] = None
    boardingGroup: Optional[str] = None
    hasCheckedBag: Optional[bool] = None
    passengerNames: Optional[List[str]] = None
