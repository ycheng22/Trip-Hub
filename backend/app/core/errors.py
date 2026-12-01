from typing import Any, Optional
from pydantic import BaseModel

class ErrorDetail(BaseModel):
    code: str
    message: str
    details: Optional[Any] = None

class ErrorResponse(BaseModel):
    error: ErrorDetail

class AppError(Exception):
    def __init__(self, status_code: int, code: str, message: str, details: Optional[Any] = None):
        self.status_code = status_code
        self.code = code
        self.message = message
        self.details = details
        super().__init__(self.message)

class NotFoundError(AppError):
    def __init__(self, message: str = "Resource not found", details: Optional[Any] = None):
        super().__init__(status_code=404, code="NOT_FOUND", message=message, details=details)

class UnauthorizedError(AppError):
    def __init__(self, message: str = "Unauthorized", details: Optional[Any] = None):
        super().__init__(status_code=401, code="UNAUTHORIZED", message=message, details=details)

class ValidationError(AppError):
    def __init__(self, message: str = "Validation failed", details: Optional[Any] = None):
        super().__init__(status_code=422, code="VALIDATION_ERROR", message=message, details=details)

class PayloadTooLargeError(AppError):
    def __init__(self, message: str = "Payload exceeds the 5MB limit", details: Optional[Any] = None):
        super().__init__(status_code=413, code="PAYLOAD_TOO_LARGE", message=message, details=details)

class TooManyRequestsError(AppError):
    def __init__(self, message: str = "Rate limit exceeded", details: Optional[Any] = None):
        super().__init__(status_code=429, code="TOO_MANY_REQUESTS", message=message, details=details)

class ServiceUnavailableError(AppError):
    def __init__(self, message: str = "Service temporarily unavailable", details: Optional[Any] = None):
        super().__init__(status_code=503, code="SERVICE_UNAVAILABLE", message=message, details=details)
