import json
import logging
from typing import Dict, Optional
from pydantic import BaseModel
from pathlib import Path

logger = logging.getLogger(__name__)

class AirportInfo(BaseModel):
    iata: str
    icao: str
    name: str
    city: str
    country: str
    lat: float
    lng: float
    ianaTimeZone: str
    isActive: bool
    dataVersion: str

class AirportService:
    def __init__(self):
        self._airports: Dict[str, AirportInfo] = {}
        self._load_data()

    def _load_data(self):
        data_path = Path(__file__).parent.parent / "data" / "airports.json"
        if not data_path.exists():
            logger.warning(f"Airport data not found at {data_path}. Run build_airports.py.")
            return

        with open(data_path, "r", encoding="utf-8") as f:
            raw_data = json.load(f)
            for iata, info in raw_data.items():
                self._airports[iata] = AirportInfo(**info)
        logger.info(f"Loaded {len(self._airports)} airports into memory.")

    def get_airport(self, iata: str) -> Optional[AirportInfo]:
        if not iata:
            return None
        return self._airports.get(iata.strip().upper())

airport_service = AirportService()
