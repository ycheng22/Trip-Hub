from typing import Optional
from app.models.common import SystemFieldsMixin, TimeTriplet, SourcedField
from app.models.enums import CardType

class CarRentalDocument(SystemFieldsMixin):
    id: str
    cardType: str = CardType.CAR_RENTAL.value
    
    company: Optional[str] = None
    company_meta: Optional[SourcedField] = None
    
    confirmationCode: Optional[str] = None
    confirmationCode_meta: Optional[SourcedField] = None
    
    pickupTime: Optional[TimeTriplet] = None
    pickupTime_meta: Optional[SourcedField] = None
    
    pickupAddress: Optional[str] = None
    pickupAddress_meta: Optional[SourcedField] = None
    
    returnTime: Optional[TimeTriplet] = None
    returnTime_meta: Optional[SourcedField] = None
    
    returnAddress: Optional[str] = None
    returnAddress_meta: Optional[SourcedField] = None
    
    carType: Optional[str] = None
    carType_meta: Optional[SourcedField] = None
    
    isAirportLocation: Optional[bool] = None
    isAirportLocation_meta: Optional[SourcedField] = None
    
    phone: Optional[str] = None
    phone_meta: Optional[SourcedField] = None
