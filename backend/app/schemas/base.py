from typing import Generic, TypeVar, List, Optional
from pydantic import BaseModel

T = TypeVar("T")

class ApiResponse(BaseModel, Generic[T]):
    data: T
    
class PaginatedResponse(BaseModel, Generic[T]):
    data: List[T]
    count: int
