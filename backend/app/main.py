import uuid
import time
from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse
from app.core.config import settings
from app.core.logging import setup_logging, logger, request_id_ctx_var, uid_ctx_var
from app.core.errors import AppError, ErrorResponse, ErrorDetail
from app.api.v1 import (
    routes_health,
    routes_trips,
    routes_flights,
    routes_parking,
    routes_rentals,
    routes_hotels,
    routes_spots,
    routes_extract,
    routes_external,
    routes_demo,
)

setup_logging(settings.log_level)

from app.api.middlewares import content_length_limit_middleware, jwt_and_app_check_middleware
from starlette.middleware.base import BaseHTTPMiddleware

_is_production = settings.env == "production"
app = FastAPI(
    title="TripHub API",
    version="0.1.0",
    docs_url=None if _is_production else "/docs",
    redoc_url=None,
    openapi_url=None if _is_production else "/openapi.json",
)

app.add_middleware(BaseHTTPMiddleware, dispatch=jwt_and_app_check_middleware)
app.add_middleware(BaseHTTPMiddleware, dispatch=content_length_limit_middleware)

@app.middleware("http")
async def add_request_context_and_log(request: Request, call_next):
    request_id = str(uuid.uuid4())
    request_id_ctx_var.set(request_id)
    uid_ctx_var.set(None)  # Reset for each request
    
    start_time = time.time()
    
    response = None
    try:
        response = await call_next(request)
        return response
    finally:
        latency = (time.time() - start_time) * 1000
        status_code = response.status_code if response else 500
        
        # Log sanitization: Only allowlisted fields
        import hashlib
        uid = uid_ctx_var.get()
        uid_hash = hashlib.sha256(uid.encode()).hexdigest()[:8] if uid else None
        
        # We don't log query params to avoid PII leak
        safe_path = request.url.path
        
        logger.info(
            "Request completed",
            extra={
                "path": safe_path,
                "status_code": status_code,
                "latency": latency,
                "uid_hash": uid_hash,
                # "error_type": exc.__class__.__name__ if exc else None (handled by exception handler if needed)
            }
        )

# Added last = outermost, so error replies from the auth middleware also carry CORS headers.
app.add_middleware(
    CORSMiddleware,
    allow_origins=[o.strip() for o in settings.cors_origins.split(",") if o.strip()],
    allow_origin_regex=r"http://localhost:\d+",
    allow_methods=["GET", "POST", "PATCH", "OPTIONS"],
    allow_headers=["Authorization", "Content-Type", "X-Op-Id", "X-Firebase-AppCheck"],
    expose_headers=["Retry-After"],
)

@app.exception_handler(AppError)
async def app_error_handler(request: Request, exc: AppError):
    return JSONResponse(
        status_code=exc.status_code,
        content=ErrorResponse(
            error=ErrorDetail(code=exc.code, message=exc.message, details=exc.details)
        ).model_dump(exclude_none=True),
    )

app.include_router(routes_health.router, tags=["health"])

@app.get("/health", tags=["health"])
@app.get("/healthz", tags=["health"])
def health_check():
    return {"status": "ok"}
app.include_router(routes_trips.router, prefix="/api/v1", tags=["trips"])
app.include_router(routes_flights.router, prefix="/api/v1", tags=["flights"])
app.include_router(routes_parking.router, prefix="/api/v1", tags=["parking"])
app.include_router(routes_rentals.router, prefix="/api/v1", tags=["rentals"])
app.include_router(routes_hotels.router, prefix="/api/v1", tags=["hotels"])
app.include_router(routes_spots.router, prefix="/api/v1", tags=["spots"])
app.include_router(routes_extract.router, prefix="/api/v1", tags=["extract"])
app.include_router(routes_external.router, prefix="/api/v1", tags=["external"])
app.include_router(routes_demo.router, prefix="/api/v1", tags=["demo"])
