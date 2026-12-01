from fastapi import Depends, Request
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from app.core.security import verify_firebase_id_token
from app.core.errors import AppError, UnauthorizedError
from app.core.logging import uid_ctx_var

def get_current_user(request: Request) -> dict:
    if not hasattr(request.state, "user"):
        raise UnauthorizedError("Missing user in request state")
    return request.state.user

def get_current_uid(request: Request) -> str:
    if not hasattr(request.state, "uid"):
        raise UnauthorizedError("Missing uid in request state")
    return request.state.uid


def require_demo_uid(request: Request) -> str:
    """Only anonymous demo visitors may pass; real accounts are never seeded."""
    uid = get_current_uid(request)
    if not getattr(request.state, "is_demo", False):
        raise AppError(status_code=403, code="DEMO_ONLY", message="This is only available in demo mode.")
    return uid
