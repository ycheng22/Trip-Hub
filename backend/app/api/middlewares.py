import time
from fastapi import Request
from fastapi.responses import JSONResponse
from app.core.security import verify_firebase_id_token
from app.core.demo import is_demo_ctx
from app.core.logging import uid_ctx_var, logger
from firebase_admin import app_check
from typing import Dict, Tuple

MAX_PAYLOAD_SIZE = 5 * 1024 * 1024  # 5MB

# Rate Limiter definitions (Token Bucket)
# uid -> {"ai": (tokens, last_refill), "write": (tokens, last_refill), "read": (tokens, last_refill)}
# ip -> {"unauth": (tokens, last_refill)}
rate_limit_store: Dict[str, Dict[str, Tuple[float, float]]] = {}

LIMITS = {
    "ai": {"rate": 5, "capacity": 5, "window": 60},
    "write": {"rate": 60, "capacity": 60, "window": 60},
    "read": {"rate": 120, "capacity": 120, "window": 60},
    "unauth": {"rate": 30, "capacity": 30, "window": 60},
}

def consume_token(key: str, bucket_type: str) -> bool:
    now = time.time()
    config = LIMITS[bucket_type]
    
    if key not in rate_limit_store:
        rate_limit_store[key] = {}
        
    if bucket_type not in rate_limit_store[key]:
        rate_limit_store[key][bucket_type] = (config["capacity"], now)
        
    tokens, last_refill = rate_limit_store[key][bucket_type]
    
    # Refill tokens
    time_passed = now - last_refill
    refill_amount = time_passed * (config["rate"] / config["window"])
    tokens = min(config["capacity"], tokens + refill_amount)
    
    if tokens >= 1:
        rate_limit_store[key][bucket_type] = (tokens - 1, now)
        return True
        
    # Update state without consuming
    rate_limit_store[key][bucket_type] = (tokens, now)
    return False

async def content_length_limit_middleware(request: Request, call_next):
    if request.method in ("POST", "PUT", "PATCH"):
        content_length = request.headers.get("content-length")
        if content_length and int(content_length) > MAX_PAYLOAD_SIZE:
            logger.warning(f"Payload too large: {content_length} bytes")
            return JSONResponse(
                status_code=413,
                content={"error": {"code": "PAYLOAD_TOO_LARGE", "message": "Payload exceeds the 5MB limit."}}
            )
    return await call_next(request)

async def jwt_and_app_check_middleware(request: Request, call_next):
    is_demo_ctx.set(False)

    # Public endpoints
    if request.url.path in ("/health", "/healthz", "/docs", "/openapi.json"):
        client_ip = request.client.host if request.client else "unknown"
        if not consume_token(client_ip, "unauth"):
            return JSONResponse(status_code=429, headers={"Retry-After": "60"}, content={"error": {"code": "TOO_MANY_REQUESTS", "message": "Too many requests"}})
        return await call_next(request)

    # Allow CORS preflight OPTIONS requests without token
    if request.method == "OPTIONS":
        return await call_next(request)
        
    auth_header = request.headers.get("Authorization")
    if not auth_header or not auth_header.startswith("Bearer "):
        return JSONResponse(
            status_code=401,
            content={"error": {"code": "UNAUTHORIZED", "message": "Missing or invalid Authorization header"}}
        )

    # Validate App Check Token (Monitor-only rollout mode)
    app_check_token = request.headers.get("X-Firebase-AppCheck")
    if app_check_token:
        try:
            app_check.verify_token(app_check_token)
        except Exception as e:
            logger.warning(f"App Check verification failed (monitor-only): {e}")
    else:
        logger.debug("App Check token not provided (monitor-only)")

    token = auth_header.split(" ")[1]
    try:
        decoded = verify_firebase_id_token(token)
        uid = decoded.get("uid") or decoded.get("user_id") or decoded.get("sub")
        if not uid:
            return JSONResponse(
                status_code=401,
                content={"error": {"code": "UNAUTHORIZED", "message": "Token does not contain a UID"}}
            )
        
        request.state.uid = uid
        request.state.user = decoded
        request.state.is_demo = (decoded.get("firebase") or {}).get("sign_in_provider") == "anonymous"
        is_demo_ctx.set(request.state.is_demo)
        uid_ctx_var.set(uid)
    except Exception as e:
        logger.warning(f"JWT Verification failed: {e}")
        return JSONResponse(
            status_code=401,
            content={"error": {"code": "UNAUTHORIZED", "message": "Invalid or expired token"}}
        )

    # Rate Limiting
    bucket_type = "read"
    if "/extract" in request.url.path:
        bucket_type = "ai"
    elif request.method in ("POST", "PUT", "PATCH", "DELETE"):
        bucket_type = "write"
        
    if not consume_token(uid, bucket_type):
        return JSONResponse(
            status_code=429,
            headers={"Retry-After": "60"},
            content={"error": {"code": "TOO_MANY_REQUESTS", "message": "Rate limit exceeded"}}
        )

    return await call_next(request)
