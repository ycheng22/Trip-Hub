from unittest.mock import patch, MagicMock
import pytest
from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

AUTH_HEADERS = {
    "Authorization": "Bearer mock_valid_token",
    "X-Firebase-AppCheck": "mock_app_check_token"
}

@patch("app.api.middlewares.app_check.verify_token")
@patch("app.api.middlewares.verify_firebase_id_token")
def test_extract_flight_invalid_file_type(mock_verify_jwt, mock_verify_app_check):
    mock_verify_jwt.return_value = {"uid": "test_uid"}
    mock_verify_app_check.return_value = MagicMock()
    
    response = client.post(
        "/api/v1/trips/test_trip/flights/extract",
        files={"file": ("test.txt", b"hello world", "text/plain")},
        data={"card_type": "FLIGHT", "direction": "DEPARTURE"},
        headers=AUTH_HEADERS
    )
    assert response.status_code == 400
    assert "image" in response.json()["error"]["message"].lower()

def test_extract_flight_large_file():
    # 6MB file should be rejected by Content-Length middleware with 413
    large_bytes = b"0" * (6 * 1024 * 1024)
    response = client.post(
        "/api/v1/trips/test_trip/flights/extract",
        files={"file": ("test.png", large_bytes, "image/png")},
        data={"card_type": "FLIGHT", "direction": "DEPARTURE"},
        headers=AUTH_HEADERS
    )
    assert response.status_code == 413
    assert response.json()["error"]["code"] == "PAYLOAD_TOO_LARGE"
