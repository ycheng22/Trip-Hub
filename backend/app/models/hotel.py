from typing import Optional
from app.models.common import SystemFieldsMixin, TimeTriplet, SourcedField
from app.models.enums import CardType

class HotelDocument(SystemFieldsMixin):
    id: str
    cardType: str = CardType.HOTEL.value
    
    hotelName: Optional[str] = None
    hotelName_meta: Optional[SourcedField] = None
    
    address: Optional[str] = None
    address_meta: Optional[SourcedField] = None
    
    checkInTime: Optional[TimeTriplet] = None
    checkInTime_meta: Optional[SourcedField] = None
    
    checkOutTime: Optional[TimeTriplet] = None
    checkOutTime_meta: Optional[SourcedField] = None
    
    phone: Optional[str] = None
    phone_meta: Optional[SourcedField] = None
    
    confirmationCode: Optional[str] = None
    confirmationCode_meta: Optional[SourcedField] = None
    
    includesBreakfast: Optional[bool] = None
    includesBreakfast_meta: Optional[SourcedField] = None
    
    includesParking: Optional[bool] = None
    includesParking_meta: Optional[SourcedField] = None
