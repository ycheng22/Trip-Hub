from enum import Enum

class CardType(str, Enum):
    TRIP = "TRIP"
    FLIGHT = "FLIGHT"
    HOTEL = "HOTEL"
    CAR_RENTAL = "CAR_RENTAL"
    SPOT = "SPOT"
    PARKING = "PARKING"

class FieldSource(str, Enum):
    USER = "USER"
    AI = "AI"

class FlightDirection(str, Enum):
    DEPARTURE = "DEPARTURE"
    RETURN = "RETURN"

class SpotCategory(str, Enum):
    FOOD = "FOOD"
    SIGHT = "SIGHT"
    SHOPPING = "SHOPPING"

class ShuttleFrequency(str, Enum):
    FREQ_10MIN = "10min"
    FREQ_30MIN = "30min"
    FREQ_1H = "1h"
