from typing import Optional, List
from app.models.common import SystemFieldsMixin, TimeTriplet, SourcedField
from app.models.enums import CardType, FlightDirection

class FlightSegmentDocument(SystemFieldsMixin):
    id: str
    cardType: str = CardType.FLIGHT.value
    
    direction: Optional[FlightDirection] = None
    direction_meta: Optional[SourcedField] = None
    
    airline: Optional[str] = None
    airline_meta: Optional[SourcedField] = None
    
    flightNumber: Optional[str] = None
    flightNumber_meta: Optional[SourcedField] = None
    
    confirmationCode: Optional[str] = None
    confirmationCode_meta: Optional[SourcedField] = None
    
    departureAirport: Optional[str] = None
    departureAirport_meta: Optional[SourcedField] = None
    
    terminal: Optional[str] = None
    terminal_meta: Optional[SourcedField] = None
    
    gate: Optional[str] = None
    gate_meta: Optional[SourcedField] = None
    
    scheduledDeparture: Optional[TimeTriplet] = None
    scheduledDeparture_meta: Optional[SourcedField] = None
    
    arrivalAirport: Optional[str] = None
    arrivalAirport_meta: Optional[SourcedField] = None
    
    scheduledArrival: Optional[TimeTriplet] = None
    scheduledArrival_meta: Optional[SourcedField] = None
    
    seat: Optional[str] = None
    seat_meta: Optional[SourcedField] = None
    
    boardingGroup: Optional[str] = None
    boardingGroup_meta: Optional[SourcedField] = None
    
    hasCheckedBag: Optional[bool] = None
    hasCheckedBag_meta: Optional[SourcedField] = None
    
    passengerNames: Optional[List[str]] = None
    passengerNames_meta: Optional[SourcedField] = None
