import re
import logging
from typing import Dict, Any
from google.cloud import firestore
from app.repositories.firestore_client import get_db

logger = logging.getLogger(__name__)

# Very simplistic regexes to detect potential PII
PII_REGEXES = {
    "dob": re.compile(r'\b(19|20)\d{2}[-/]\d{1,2}[-/]\d{1,2}\b'),
    "credit_card": re.compile(r'\b(?:\d[ -]*?){13,16}\b'),
    "frequent_flyer": re.compile(r'\b[A-Z0-9]{6,12}\b', re.IGNORECASE),
    "passport": re.compile(r'\b[A-Z0-9]{8,9}\b', re.IGNORECASE)
}

# In-memory counter for alerts
pii_alert_counters: Dict[str, int] = {
    "dob": 0,
    "credit_card": 0,
    "frequent_flyer": 0,
    "passport": 0,
    "total": 0
}

def scan_and_redact(data: Any) -> Any:
    """
    Recursively scans the extracted JSON data (dicts and lists). If a string value matches PII regex,
    it clears the value and increments the counter in Firestore.
    """
    metrics_to_increment = {}

    def _scan(node: Any):
        if isinstance(node, dict):
            for key, item in node.items():
                if isinstance(item, dict) and "value" in item:
                    val = item.get("value")
                    if isinstance(val, str):
                        redacted = False
                        for pii_type, regex in PII_REGEXES.items():
                            # Do not treat valid 5-6 character confirmation codes as passport/frequent flyer
                            if key == "confirmationCode" and pii_type in ("frequent_flyer", "passport") and len(val.strip()) <= 6:
                                continue
                                
                            # Do not redact the exact direction strings
                            if key == "direction" and val.upper() in ["DEPARTURE", "RETURN"]:
                                continue

                            if regex.search(val):
                                # PII found!
                                logger.warning(f"PII Scanner: Detected potential {pii_type} in field {key}. Redacting.")
                                metrics_to_increment[pii_type] = metrics_to_increment.get(pii_type, 0) + 1
                                pii_alert_counters[pii_type] = pii_alert_counters.get(pii_type, 0) + 1
                                pii_alert_counters["total"] = pii_alert_counters.get("total", 0) + 1
                                redacted = True
                                break
                        if redacted:
                            item["value"] = None
                            item["confidence"] = 0.0
                elif isinstance(item, (dict, list)):
                    _scan(item)
        elif isinstance(node, list):
            for elem in node:
                if isinstance(elem, (dict, list)):
                    _scan(elem)

    _scan(data)
    
    if metrics_to_increment:
        try:
            db = get_db()
            import datetime
            today = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%d")
            doc_ref = db.collection("metrics").document("pii_hits").collection("daily").document(today)
            updates = {k: firestore.Increment(v) for k, v in metrics_to_increment.items()}
            updates["total"] = firestore.Increment(sum(metrics_to_increment.values()))
            doc_ref.set(updates, merge=True)
        except Exception as e:
            logger.error(f"Failed to write PII metrics to Firestore: {e}")

    return data
