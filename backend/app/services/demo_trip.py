"""The sample trip each demo visitor gets. Everything here is fictional and dated relative to today."""
from dataclasses import dataclass, field
from datetime import date, datetime, time, timedelta, timezone
from typing import Any, List, Tuple
from uuid import NAMESPACE_URL, uuid5
from zoneinfo import ZoneInfo

from app.models.car_rental import CarRentalDocument
from app.models.common import ChecklistItem, SourcedField, TimeTriplet
from app.models.enums import FlightDirection, ShuttleFrequency, SpotCategory
from app.models.flight import FlightSegmentDocument
from app.models.hotel import HotelDocument
from app.models.parking import ParkingDocument
from app.models.spot import SpotDocument
from app.models.trip import TripDocument

CLT = "America/New_York"
SFO = "America/Los_Angeles"


@dataclass
class DemoTrip:
    trip: TripDocument
    cards: List[Tuple[str, Any]] = field(default_factory=list)  # (subcollection, document)


def demo_trip_id(uid: str) -> str:
    return str(uuid5(NAMESPACE_URL, f"triphub-demo:{uid}"))


def demo_today() -> date:
    return datetime.now(ZoneInfo(CLT)).date()


def build_demo_trip(uid: str, today: date) -> DemoTrip:
    trip_id = demo_trip_id(uid)
    now = datetime.now(timezone.utc)
    depart = today + timedelta(days=1)

    def at(day_offset: int, hhmm: str, zone: str) -> TimeTriplet:
        hour, minute = map(int, hhmm.split(":"))
        local = datetime.combine(depart + timedelta(days=day_offset), time(hour, minute), ZoneInfo(zone))
        return TimeTriplet(
            utcInstant=local.astimezone(timezone.utc),
            ianaTimeZone=zone,
            rawLocalText=local.strftime("%Y-%m-%d %H:%M"),
            confirmedByUser=True,
        )

    def make(doc_class, slot: str, **fields):
        meta = {f"{name}_meta": SourcedField(fieldUpdatedAt=now) for name in fields}
        return doc_class(
            id=str(uuid5(NAMESPACE_URL, f"{trip_id}:{slot}")),
            tripId=trip_id, userId=uid, createdAt=now, updatedAt=now, **fields, **meta,
        )

    def item(slot: str, text: str, color=None, done=False) -> ChecklistItem:
        return ChecklistItem(
            id=str(uuid5(NAMESPACE_URL, f"{trip_id}:check:{slot}")), text=text, color=color, done=done, updatedAt=now
        )

    trip = TripDocument(
        tripId=trip_id, userId=uid, createdAt=now, updatedAt=now,
        name="San Francisco long weekend", name_meta=SourcedField(fieldUpdatedAt=now),
        destination="San Francisco", destination_meta=SourcedField(fieldUpdatedAt=now),
        checklist=[
            item("id", "ID / passport", "red", True),
            item("charger", "Phone charger", "blue", True),
            item("jacket", "Warm jacket for the bridge walk", "blue"),
            item("hotel", "Call the hotel about early check-in", "amber"),
            item("fuel", "Refuel before returning the car", "red"),
            item("plants", "Water the plants"),
        ],
    )

    cards = [
        ("parking", make(
            ParkingDocument, "parking",
            lotName="CLT Long Term 2", address="5501 Josh Birmingham Pkwy, Charlotte, NC 28208",
            spotNumber="C-14", landmark="Row C, two rows from the shuttle stop by the light pole",
            entryTime=at(0, "05:30", CLT), exitTime=at(3, "22:00", CLT),
            dailyRate=10.0, hasShuttle=True, shuttleFrequency=ShuttleFrequency.FREQ_10MIN,
            needsPhoneReservation=False, shuttlePhone="704-555-0142",
        )),
        ("flights", make(
            FlightSegmentDocument, "flight-out",
            direction=FlightDirection.DEPARTURE, airline="Blue Ridge Air", flightNumber="1842",
            confirmationCode="DEMO01", departureAirport="CLT", arrivalAirport="SFO", terminal="A", gate="A12",
            scheduledDeparture=at(0, "07:45", CLT), scheduledArrival=at(0, "10:20", SFO),
            seat="14A", boardingGroup="B", hasCheckedBag=True,
        )),
        ("rentals", make(
            CarRentalDocument, "rental",
            company="Hertz", confirmationCode="DEMO02", carType="Compact SUV", isAirportLocation=True,
            pickupTime=at(0, "11:15", SFO), pickupAddress="780 N McDonnell Rd, San Francisco, CA 94128",
            returnTime=at(3, "10:45", SFO), returnAddress="780 N McDonnell Rd, San Francisco, CA 94128",
            phone="650-555-0118",
        )),
        ("hotels", make(
            HotelDocument, "hotel-1",
            hotelName="Harborlight Inn", address="Fisherman's Wharf, San Francisco, CA 94133",
            checkInTime=at(0, "15:00", SFO), checkOutTime=at(1, "11:00", SFO),
            phone="415-555-0163", confirmationCode="DEMO03", includesBreakfast=True, includesParking=False,
        )),
        ("hotels", make(
            HotelDocument, "hotel-2",
            hotelName="Cable Hill Hotel", address="Nob Hill, San Francisco, CA 94108",
            checkInTime=at(1, "15:00", SFO), checkOutTime=at(3, "11:00", SFO),
            phone="415-555-0187", confirmationCode="DEMO04", includesBreakfast=False, includesParking=True,
        )),
        ("flights", make(
            FlightSegmentDocument, "flight-back",
            direction=FlightDirection.RETURN, airline="Blue Ridge Air", flightNumber="1867",
            confirmationCode="DEMO01", departureAirport="SFO", arrivalAirport="CLT", terminal="1", gate="B6",
            scheduledDeparture=at(3, "13:10", SFO), scheduledArrival=at(3, "21:05", CLT),
            seat="15C", boardingGroup="C", hasCheckedBag=True,
        )),
        ("spots", make(
            SpotDocument, "spot-bridge",
            spotName="Golden Gate Bridge", address="Golden Gate Bridge, San Francisco, CA",
            category=SpotCategory.SIGHT, notes="Best light before 10 AM. Walk from the Welcome Center.", hasVisited=False,
        )),
        ("spots", make(
            SpotDocument, "spot-ferry",
            spotName="Ferry Building", address="1 Ferry Building, San Francisco, CA 94111",
            category=SpotCategory.FOOD, notes="Lunch at the marketplace.", hasVisited=False,
        )),
        ("spots", make(
            SpotDocument, "spot-union",
            spotName="Union Square", address="333 Post St, San Francisco, CA 94108",
            category=SpotCategory.SHOPPING, notes="Gifts for the family.", hasVisited=False,
        )),
    ]
    return DemoTrip(trip=trip, cards=cards)
