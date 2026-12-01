from pydantic import BaseModel, Field
from typing import Optional, Generic, TypeVar, List
from datetime import datetime

T = TypeVar('T')

class ExtractedField(BaseModel, Generic[T]):
    value: Optional[T] = None
    confidence: Optional[float] = None

class ResolvedTime(BaseModel):
    utcInstant: Optional[datetime] = None
    ianaTimeZone: Optional[str] = None
    rawLocalText: Optional[str] = None
    needsUserConfirmation: bool = True

class FlightSegment(BaseModel):
    direction: Optional[ExtractedField[str]] = None  # 'DEPARTURE' or 'RETURN'
    airline: Optional[ExtractedField[str]] = None
    flightNumber: Optional[ExtractedField[str]] = None
    departureAirportIata: Optional[ExtractedField[str]] = None
    departureTerminal: Optional[ExtractedField[str]] = None
    departureGate: Optional[ExtractedField[str]] = None
    scheduledDepartLocalText: Optional[ExtractedField[str]] = None
    arrivalAirportIata: Optional[ExtractedField[str]] = None
    arrivalTerminal: Optional[ExtractedField[str]] = None
    arrivalGate: Optional[ExtractedField[str]] = None
    scheduledArriveLocalText: Optional[ExtractedField[str]] = None
    seatNumber: Optional[ExtractedField[str]] = None
    boardingGroup: Optional[ExtractedField[str]] = None
    confirmationCode: Optional[ExtractedField[str]] = None
    resolvedDepartureTime: Optional[ResolvedTime] = None
    resolvedArrivalTime: Optional[ResolvedTime] = None

class FlightExtractionResult(BaseModel):
    # Direction of primary flight ('DEPARTURE' or 'RETURN')
    direction: Optional[ExtractedField[str]] = None
    
    # Core flight data (No PII) - Outbound/First flight
    airline: Optional[ExtractedField[str]] = None
    flightNumber: Optional[ExtractedField[str]] = None
    departureAirportIata: Optional[ExtractedField[str]] = None
    departureTerminal: Optional[ExtractedField[str]] = None
    departureGate: Optional[ExtractedField[str]] = None
    scheduledDepartLocalText: Optional[ExtractedField[str]] = None
    arrivalAirportIata: Optional[ExtractedField[str]] = None
    arrivalTerminal: Optional[ExtractedField[str]] = None
    arrivalGate: Optional[ExtractedField[str]] = None
    scheduledArriveLocalText: Optional[ExtractedField[str]] = None
    seatNumber: Optional[ExtractedField[str]] = None
    boardingGroup: Optional[ExtractedField[str]] = None
    confirmationCode: Optional[ExtractedField[str]] = None
    
    # Multi-flight list (contains all detected segments e.g. Outbound + Return)
    flights: Optional[List[FlightSegment]] = None
    
    # Metadata
    extractionRunId: Optional[str] = None
    rawText: Optional[str] = None
    
    # Resolved times (filled by backend after AI extraction)
    resolvedDepartureTime: Optional[ResolvedTime] = None
    resolvedArrivalTime: Optional[ResolvedTime] = None
