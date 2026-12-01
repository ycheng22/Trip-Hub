import re
import logging
from datetime import datetime
from typing import Optional
from zoneinfo import ZoneInfo
from dateutil.parser import parse as parse_date
from dateutil.parser._parser import ParserError

from app.schemas.extraction import ResolvedTime
from app.services.airport_service import airport_service

logger = logging.getLogger(__name__)

def contains_year(text: str) -> bool:
    """Very basic check to see if the text contains a 4-digit year or 2-digit year like '23' or '24' 
    but 4-digit is safer. Let's just look for 4 digits starting with 19 or 20."""
    return bool(re.search(r'\b(19|20)\d{2}\b', text))

def resolve_time(raw_local_text: str, airport_iata: str) -> ResolvedTime:
    if not raw_local_text:
        return ResolvedTime(needsUserConfirmation=True, rawLocalText=raw_local_text)

    airport = airport_service.get_airport(airport_iata)
    
    needs_confirmation = False
    iana_tz = None
    
    if airport and airport.ianaTimeZone:
        iana_tz = airport.ianaTimeZone
    else:
        # Cannot fallback to UTC or device timezone
        needs_confirmation = True

    if not contains_year(raw_local_text):
        needs_confirmation = True

    utc_instant = None

    if iana_tz:
        try:
            # Parse the naive local time
            # fuzzy_with_tokens could be used, but parse() is fine
            # If year is missing, dateutil parse defaults to current year
            naive_dt = parse_date(raw_local_text, fuzzy=True)
            
            # Localize it
            tz = ZoneInfo(iana_tz)
            aware_dt = naive_dt.replace(tzinfo=tz)
            
            # Convert to UTC
            utc_instant = aware_dt.astimezone(ZoneInfo("UTC"))
        except (ParserError, ValueError, OverflowError):
            logger.warning(f"Failed to parse date string: {raw_local_text}")
            needs_confirmation = True
    else:
        # If no timezone, we can't reliably produce a UTC instant
        needs_confirmation = True

    return ResolvedTime(
        utcInstant=utc_instant,
        ianaTimeZone=iana_tz,
        rawLocalText=raw_local_text,
        needsUserConfirmation=needs_confirmation
    )
