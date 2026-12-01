from typing import Optional
from app.models.common import SystemFieldsMixin, SourcedField
from app.models.enums import CardType, SpotCategory

class SpotDocument(SystemFieldsMixin):
    id: str
    cardType: str = CardType.SPOT.value
    
    spotName: Optional[str] = None
    spotName_meta: Optional[SourcedField] = None
    
    address: Optional[str] = None
    address_meta: Optional[SourcedField] = None
    
    category: Optional[SpotCategory] = None
    category_meta: Optional[SourcedField] = None
    
    notes: Optional[str] = None
    notes_meta: Optional[SourcedField] = None
    
    hasVisited: Optional[bool] = None
    hasVisited_meta: Optional[SourcedField] = None
