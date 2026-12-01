import pytest
from datetime import datetime, timezone
from zoneinfo import ZoneInfo
from app.services.time_resolver import resolve_time

def test_resolve_time_valid_airport_and_year():
    # SFO is in America/Los_Angeles
    res = resolve_time("2024-10-24 14:30", "SFO")
    assert not res.needsUserConfirmation
    assert res.ianaTimeZone == "America/Los_Angeles"
    assert res.utcInstant is not None
    
    # 2024-10-24 14:30 PDT = 21:30 UTC
    expected = datetime(2024, 10, 24, 21, 30, tzinfo=timezone.utc)
    assert res.utcInstant == expected

def test_resolve_time_missing_year():
    res = resolve_time("Oct 24 14:30", "SFO")
    assert res.needsUserConfirmation
    assert res.ianaTimeZone == "America/Los_Angeles"
    # Even if we parse it, we must flag it for confirmation

def test_resolve_time_invalid_airport():
    res = resolve_time("2024-10-24 14:30", "INVALID")
    assert res.needsUserConfirmation
    assert res.ianaTimeZone is None
    assert res.utcInstant is None

def test_resolve_time_empty_text():
    res = resolve_time("", "SFO")
    assert res.needsUserConfirmation

def test_resolve_time_dst_transition():
    # PST/PDT boundary test
    # SFO switches to PST on Nov 3, 2024 at 2:00 AM
    res1 = resolve_time("2024-11-02 14:30", "SFO") # PDT (UTC-7)
    assert res1.utcInstant == datetime(2024, 11, 2, 21, 30, tzinfo=timezone.utc)
    
    res2 = resolve_time("2024-11-04 14:30", "SFO") # PST (UTC-8)
    assert res2.utcInstant == datetime(2024, 11, 4, 22, 30, tzinfo=timezone.utc)

def test_resolve_time_arizona():
    # Arizona (America/Phoenix) does not observe DST (UTC-7 year round)
    # PHX = Phoenix Sky Harbor
    res_summer = resolve_time("2024-07-01 12:00", "PHX")
    assert res_summer.utcInstant == datetime(2024, 7, 1, 19, 0, tzinfo=timezone.utc)
    
    res_winter = resolve_time("2024-01-01 12:00", "PHX")
    assert res_winter.utcInstant == datetime(2024, 1, 1, 19, 0, tzinfo=timezone.utc)

def test_resolve_time_london():
    # LHR = London Heathrow (Europe/London)
    # BST in summer (UTC+1), GMT in winter (UTC)
    res_summer = resolve_time("2024-07-01 12:00", "LHR")
    assert res_summer.utcInstant == datetime(2024, 7, 1, 11, 0, tzinfo=timezone.utc)

    res_winter = resolve_time("2024-01-01 12:00", "LHR")
    assert res_winter.utcInstant == datetime(2024, 1, 1, 12, 0, tzinfo=timezone.utc)
