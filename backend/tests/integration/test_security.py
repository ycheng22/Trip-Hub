import pytest
import os
import tempfile
from fastapi.testclient import TestClient
from app.main import app
from app.services.ai.pii_scanner import scan_and_redact

client = TestClient(app)

def test_unauthenticated_access_returns_401():
    response = client.get("/api/v1/trips")
    assert response.status_code == 401
    assert response.json()["error"]["code"] == "UNAUTHORIZED"

def test_healthz_endpoint_is_public():
    response = client.get("/healthz")
    assert response.status_code == 200

def test_payload_too_large():
    # Generate a 6MB string
    large_payload = b"x" * (6 * 1024 * 1024)
    response = client.post("/api/v1/trips", data=large_payload, headers={"Content-Type": "application/json"})
    assert response.status_code == 413
    assert response.json()["error"]["code"] == "PAYLOAD_TOO_LARGE"

def test_pii_scanner():
    data = {
        "flights": [
            {
                "passengerName": {"value": "John Doe", "confidence": 1.0},
                "passportNumber": {"value": "A12345678", "confidence": 1.0},
                "frequentFlyer": {"value": "AA1234567", "confidence": 1.0},
                "confirmationCode": {"value": "XYZ123", "confidence": 1.0}, # valid 6-char PNR
            }
        ]
    }
    redacted_data = scan_and_redact(data)
    
    # Assert passport and frequent flyer were redacted
    assert redacted_data["flights"][0]["passportNumber"]["value"] is None
    assert redacted_data["flights"][0]["frequentFlyer"]["value"] is None
    
    # Assert confirmation code was NOT redacted
    assert redacted_data["flights"][0]["confirmationCode"]["value"] == "XYZ123"
    
    # Assert passenger name was NOT redacted
    assert redacted_data["flights"][0]["passengerName"]["value"] == "John Doe"
