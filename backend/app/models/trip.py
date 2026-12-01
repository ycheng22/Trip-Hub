from typing import List, Optional
from app.models.common import ChecklistItem, SystemFieldsMixin, TimeTriplet, SourcedField
from app.models.enums import CardType

class TripDocument(SystemFieldsMixin):
    cardType: str = CardType.TRIP.value
    
    # Business fields
    name: Optional[str] = None
    name_meta: Optional[SourcedField] = None
    
    destination: Optional[str] = None
    destination_meta: Optional[SourcedField] = None
    
    departureTime: Optional[TimeTriplet] = None
    departureTime_meta: Optional[SourcedField] = None
    
    arrivalTime: Optional[TimeTriplet] = None
    arrivalTime_meta: Optional[SourcedField] = None

    # None = never customized (clients show defaults); [] = intentionally empty.
    checklist: Optional[List[ChecklistItem]] = None
