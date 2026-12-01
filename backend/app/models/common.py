from typing import Literal, Optional, Any
from datetime import datetime
from pydantic import BaseModel, Field
from app.models.enums import FieldSource

class TimeTriplet(BaseModel):
    utcInstant: datetime
    ianaTimeZone: str
    rawLocalText: str
    confirmedByUser: bool = False

class ChecklistItem(BaseModel):
    """One line of a trip's packing/to-do checklist (a colored note)."""
    id: str = Field(min_length=1, max_length=64)
    text: str = Field(min_length=1, max_length=200)
    color: Optional[Literal["red", "amber", "blue"]] = None
    done: bool = False
    updatedAt: datetime = Field(default_factory=datetime.now)

MAX_CHECKLIST_ITEMS = 50

class SourcedField(BaseModel):
    source: FieldSource = FieldSource.USER
    fieldUpdatedAt: datetime = Field(default_factory=datetime.now)

class SystemFieldsMixin(BaseModel):
    tripId: str
    userId: str
    cardType: str
    createdAt: datetime
    updatedAt: datetime
    schemaVersion: int = 1
    isDeleted: bool = False
    deletedAt: Optional[datetime] = None
