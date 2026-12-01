from typing import Optional
from app.models.common import SystemFieldsMixin, TimeTriplet, SourcedField
from app.models.enums import CardType, ShuttleFrequency

class ParkingDocument(SystemFieldsMixin):
    id: str
    cardType: str = CardType.PARKING.value
    
    lotName: Optional[str] = None
    lotName_meta: Optional[SourcedField] = None
    
    address: Optional[str] = None
    address_meta: Optional[SourcedField] = None
    
    spotNumber: Optional[str] = None
    spotNumber_meta: Optional[SourcedField] = None
    
    landmark: Optional[str] = None
    landmark_meta: Optional[SourcedField] = None
    
    entryTime: Optional[TimeTriplet] = None
    entryTime_meta: Optional[SourcedField] = None
    
    exitTime: Optional[TimeTriplet] = None
    exitTime_meta: Optional[SourcedField] = None
    
    dailyRate: Optional[float] = None
    dailyRate_meta: Optional[SourcedField] = None
    
    hasShuttle: Optional[bool] = None
    hasShuttle_meta: Optional[SourcedField] = None
    
    shuttleFrequency: Optional[ShuttleFrequency] = None
    shuttleFrequency_meta: Optional[SourcedField] = None
    
    needsPhoneReservation: Optional[bool] = None
    needsPhoneReservation_meta: Optional[SourcedField] = None
    
    shuttlePhone: Optional[str] = None
    shuttlePhone_meta: Optional[SourcedField] = None
