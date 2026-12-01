"""Hourly weather at an airport via Open-Meteo (free, no key). Cached 1h."""
import time
from datetime import datetime, timezone

from app.services.airport_service import AirportInfo
from app.services.http_client import get_with_retry, UpstreamUnavailable

_OPEN_METEO_URL = "https://api.open-meteo.com/v1/forecast"
_CACHE_TTL_SECONDS = 3600


def condition_for(code: int | None) -> str:
    if code is None:
        return "Unknown"
    if code == 0:
        return "Clear"
    if code in (1, 2, 3):
        return "Partly cloudy"
    if code in (45, 48):
        return "Fog"
    if 51 <= code <= 57:
        return "Drizzle"
    if 61 <= code <= 67:
        return "Rain"
    if 71 <= code <= 77:
        return "Snow"
    if 80 <= code <= 82:
        return "Showers"
    if code in (85, 86):
        return "Snow showers"
    if 95 <= code <= 99:
        return "Thunderstorm"
    return "Unknown"


class WeatherService:
    def __init__(self):
        self._cache: dict[tuple[str, str], tuple[float, dict]] = {}

    async def get_hourly(self, airport: AirportInfo, at: datetime) -> dict:
        at_hour = at.astimezone(timezone.utc).replace(minute=0, second=0, microsecond=0)
        key = (airport.iata, at_hour.isoformat())
        cached = self._cache.get(key)
        if cached and cached[0] > time.time():
            return cached[1]

        day = at_hour.date().isoformat()
        response = await get_with_retry(_OPEN_METEO_URL, params={
            "latitude": airport.lat,
            "longitude": airport.lng,
            "hourly": "temperature_2m,weather_code,precipitation_probability,wind_speed_10m",
            "timezone": "GMT",
            "temperature_unit": "fahrenheit",
            "wind_speed_unit": "mph",
            "start_date": day,
            "end_date": day,
        })
        try:
            hourly = response.json()["hourly"]
            idx = hourly["time"].index(at_hour.strftime("%Y-%m-%dT%H:00"))
        except (KeyError, ValueError) as e:
            raise UpstreamUnavailable("unexpected weather payload") from e

        code = hourly["weather_code"][idx]
        result = {
            "iata": airport.iata,
            "at": at_hour.isoformat().replace("+00:00", "Z"),
            "tempF": hourly["temperature_2m"][idx],
            "weatherCode": code,
            "condition": condition_for(code),
            "precipProbability": hourly["precipitation_probability"][idx],
            "windMph": hourly["wind_speed_10m"][idx],
            "source": "open-meteo",
        }
        self._cache[key] = (time.time() + _CACHE_TTL_SECONDS, result)
        return result


weather_service = WeatherService()
