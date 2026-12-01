import pytest
from app.services.ai.prompts import FLIGHT_EXTRACTION_PROMPT
from app.schemas.extraction import FlightExtractionResult
from app.services.ai.pii_scanner import scan_and_redact, pii_alert_counters

def test_prompt_contains_defense():
    """First layer: The prompt must explicitly forbid PII."""
    prompt = FLIGHT_EXTRACTION_PROMPT.lower()
    assert "pii" in prompt
    assert "passport" in prompt
    assert "birth" in prompt
    assert "frequent flyer" in prompt

def test_schema_has_no_pii():
    """Second layer: The extraction schema must not contain PII fields."""
    schema_fields = FlightExtractionResult.model_fields.keys()
    
    forbidden_keywords = ["passport", "dob", "birth", "ffn", "frequent", "ssn", "id_number"]
    for field in schema_fields:
        for keyword in forbidden_keywords:
            assert keyword not in field.lower(), f"PII field '{field}' found in schema!"

def test_pii_scanner_redacts_and_counts():
    """Third layer: The scanner regex clears fields and increments counter."""
    # Reset counters for clean test
    pii_alert_counters["dob"] = 0
    pii_alert_counters["total"] = 0

    mock_ai_output = {
        "airline": {"value": "Delta", "confidence": 0.9},
        "flightNumber": {"value": "DL123", "confidence": 0.9},
        # Simulate AI hallucinating or ignoring prompt
        "confirmationCode": {"value": "A1B2C3", "confidence": 0.8}, # A standard 6-char string
        "seatNumber": {"value": "1990-01-01", "confidence": 0.9} # A DOB-like string
    }

    sanitized = scan_and_redact(mock_ai_output)

    # Airline/flight remain
    assert sanitized["airline"]["value"] == "Delta"
    
    # Confirmation code is NOT redacted because passport regex was removed
    assert sanitized["confirmationCode"]["value"] == "A1B2C3"
    assert sanitized["confirmationCode"]["confidence"] == 0.8
    
    # Seat got redacted as DOB
    assert sanitized["seatNumber"]["value"] is None

    # Counters should be incremented
    assert pii_alert_counters["dob"] >= 1
    assert pii_alert_counters["total"] >= 1
