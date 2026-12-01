"""Read-only external data: airports, weather, FAA airport status."""
from datetime import datetime, timedelta, timezone

from fastapi import APIRouter, Query

from app.core.errors import AppError, ValidationError
from app.services.airport_service import airport_service
from app.services.config_service import config_service
from app.services.http_client import UpstreamUnavailable
from app.services.weather_service import weather_service
from app.services.faa_service import faa_service

router = APIRouter()

_MAX_CODES = 10
_WEATHER_HORIZON = timedelta(days=7)


def _feature_disabled(name: str) -> AppError:
    return AppError(503, "FEATURE_DISABLED", f"{name} is temporarily disabled")


def _upstream_unavailable(name: str) -> AppError:
    return AppError(503, "UPSTREAM_UNAVAILABLE", f"{name} source is unavailable")


def _require_airport(iata: str):
    airport = airport_service.get_airport(iata)
    if airport is None:
        raise AppError(404, "AIRPORT_NOT_FOUND", "Unknown airport code")
    return airport


@router.get("/airports")
def get_airports(codes: str = Query(..., description="Comma-separated IATA codes")):
    requested = [c.strip().upper() for c in codes.split(",") if c.strip()]
    if len(requested) > _MAX_CODES:
        raise ValidationError(f"At most {_MAX_CODES} codes per request")
    data = []
    for code in dict.fromkeys(requested):
        a = airport_service.get_airport(code)
        if a:
            data.append({
                "iata": a.iata, "name": a.name, "city": a.city, "country": a.country,
                "lat": a.lat, "lng": a.lng, "ianaTimeZone": a.ianaTimeZone,
            })
    return {"data": data}


@router.get("/weather")
async def get_weather(iata: str, at: datetime):
    if not config_service.is_weather_enabled:
        raise _feature_disabled("Weather")
    airport = _require_airport(iata)
    if at.tzinfo is None:
        raise ValidationError("'at' must include a UTC offset")
    now = datetime.now(timezone.utc)
    if at < now - timedelta(hours=1) or at > now + _WEATHER_HORIZON:
        raise ValidationError("'at' must be within the next 7 days")
    try:
        return {"data": await weather_service.get_hourly(airport, at)}
    except UpstreamUnavailable:
        raise _upstream_unavailable("Weather")


@router.get("/faa/{iata}")
async def get_faa_status(iata: str):
    if not config_service.is_faa_enabled:
        raise _feature_disabled("FAA status")
    airport = _require_airport(iata)
    return {"data": await faa_service.status_for(airport)}
