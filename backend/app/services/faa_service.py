"""FAA NAS airport status (airport-level, US only). Whole feed cached 5 min."""
import time
import xml.etree.ElementTree as ET
from datetime import datetime, timedelta, timezone
from typing import Optional

from app.services.airport_service import AirportInfo
from app.services.http_client import get_with_retry, UpstreamUnavailable

_FAA_URL = "https://nasstatus.faa.gov/api/airport-status-information"
_CACHE_TTL_SECONDS = 300
_STALE_AFTER = timedelta(minutes=15)
# Closures that only affect private/general-aviation traffic, not airline passengers.
_GA_ONLY_MARKERS = ("TRANSIENT GA", "NON SKED")


def _text(el: Optional[ET.Element], tag: str) -> Optional[str]:
    if el is None:
        return None
    child = el.find(tag)
    if child is None or child.text is None:
        return None
    return child.text.strip() or None


def _event(type_: str, reason=None, avg=None, max_=None, trend=None, end=None) -> dict:
    return {"type": type_, "reason": reason, "avgDelay": avg, "maxDelay": max_, "trend": trend, "endTime": end}


def parse_feed(xml_text: str) -> tuple[Optional[datetime], dict[str, list[dict]]]:
    root = ET.fromstring(xml_text)
    updated_at = None
    raw_time = _text(root, "Update_Time")
    if raw_time:
        try:
            updated_at = datetime.strptime(raw_time, "%a %b %d %H:%M:%S %Y GMT").replace(tzinfo=timezone.utc)
        except ValueError:
            updated_at = None

    events: dict[str, list[dict]] = {}

    def add(arpt: Optional[str], ev: dict):
        if arpt:
            events.setdefault(arpt.upper(), []).append(ev)

    for gd in root.iter("Ground_Delay"):
        add(_text(gd, "ARPT"), _event("ground_delay", _text(gd, "Reason"), _text(gd, "Avg"), _text(gd, "Max")))

    for gs_list in root.iter("Ground_Stop_List"):
        for prog in gs_list.findall("Program"):
            add(_text(prog, "ARPT"), _event("ground_stop", _text(prog, "Reason"), end=_text(prog, "End_Time")))

    for delay in root.iter("Delay"):
        arpt, reason = _text(delay, "ARPT"), _text(delay, "Reason")
        for ad in delay.findall("Arrival_Departure"):
            kind = "arrival_delay" if (ad.get("Type") or "").lower() == "arrival" else "departure_delay"
            add(arpt, _event(kind, reason, _text(ad, "Min"), _text(ad, "Max"), _text(ad, "Trend")))

    for closure in root.iter("Airport_Closure_List"):
        for ap in closure.findall("Airport"):
            reason = _text(ap, "Reason") or ""
            if any(m in reason.upper() for m in _GA_ONLY_MARKERS):
                continue
            add(_text(ap, "ARPT"), _event("closure", reason or None, end=_text(ap, "Reopen")))

    return updated_at, events


class FaaService:
    def __init__(self):
        self._cached: Optional[tuple[float, Optional[datetime], dict]] = None

    async def fetch_all(self) -> tuple[Optional[datetime], dict[str, list[dict]]]:
        if self._cached and self._cached[0] > time.time():
            return self._cached[1], self._cached[2]
        response = await get_with_retry(_FAA_URL)
        try:
            updated_at, events = parse_feed(response.text)
        except ET.ParseError as e:
            raise UpstreamUnavailable("unparseable FAA feed") from e
        self._cached = (time.time() + _CACHE_TTL_SECONDS, updated_at, events)
        return updated_at, events

    async def status_for(self, airport: AirportInfo) -> dict:
        base = {"iata": airport.iata, "updatedAt": None, "events": []}
        if airport.country != "US":
            return {**base, "state": "unavailable", "reason": "not_covered"}
        try:
            updated_at, events = await self.fetch_all()
        except UpstreamUnavailable:
            return {**base, "state": "unavailable", "reason": "upstream_error"}

        updated_iso = updated_at.isoformat().replace("+00:00", "Z") if updated_at else None
        if updated_at is None or datetime.now(timezone.utc) - updated_at > _STALE_AFTER:
            return {**base, "updatedAt": updated_iso, "state": "unavailable", "reason": "stale"}

        airport_events = events.get(airport.iata, [])
        return {
            **base,
            "updatedAt": updated_iso,
            "state": "events" if airport_events else "normal",
            "reason": None,
            "events": airport_events,
        }


faa_service = FaaService()
