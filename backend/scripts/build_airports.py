import csv
import json
import urllib.request
import logging
from io import StringIO
from timezonefinder import TimezoneFinder

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

AIRPORTS_CSV_URL = "https://davidmegginson.github.io/ourairports-data/airports.csv"
OUTPUT_JSON_PATH = "d:/Github_Clones/TripHub/backend/app/data/airports.json"

def build_airports():
    logger.info(f"Downloading airports data from {AIRPORTS_CSV_URL}...")
    req = urllib.request.Request(AIRPORTS_CSV_URL, headers={'User-Agent': 'Mozilla/5.0'})
    with urllib.request.urlopen(req) as response:
        content = response.read().decode('utf-8')

    logger.info("Parsing CSV...")
    f = StringIO(content)
    reader = csv.DictReader(f)
    
    tf = TimezoneFinder()
    airports = {}
    
    count_processed = 0
    count_missing_tz = 0

    for row in reader:
        iata = row.get('iata_code', '').strip().upper()
        if not iata:
            continue
            
        status = row.get('type', '')
        if status == 'closed':
            continue
            
        try:
            lat = float(row.get('latitude_deg', 0))
            lng = float(row.get('longitude_deg', 0))
        except ValueError:
            continue
            
        iana_tz = tf.timezone_at(lat=lat, lng=lng)
        if not iana_tz:
            count_missing_tz += 1
            logger.warning(f"Could not resolve timezone for {iata} at {lat}, {lng}")
            continue
            
        airports[iata] = {
            "iata": iata,
            "icao": row.get('ident', ''),
            "name": row.get('name', ''),
            "city": row.get('municipality', ''),
            "country": row.get('iso_country', ''),
            "lat": lat,
            "lng": lng,
            "ianaTimeZone": iana_tz,
            "isActive": True,
            "dataVersion": "1.0"
        }
        count_processed += 1

    import os
    os.makedirs(os.path.dirname(OUTPUT_JSON_PATH), exist_ok=True)
    
    with open(OUTPUT_JSON_PATH, "w", encoding="utf-8") as out_f:
        json.dump(airports, out_f, ensure_ascii=False, indent=2)
        
    logger.info(f"Successfully processed {count_processed} airports. Wrote to {OUTPUT_JSON_PATH}")
    logger.info(f"Skipped {count_missing_tz} airports due to missing timezone resolution.")

if __name__ == "__main__":
    build_airports()
