import pytest
from unittest.mock import patch, MagicMock
from app.core.security import verify_firebase_id_token
from app.core.errors import UnauthorizedError

@patch("app.core.security.id_token.verify_firebase_token")
def test_verify_token_success(mock_verify):
    mock_verify.return_value = {"uid": "test_uid", "email": "test@example.com"}
    result = verify_firebase_id_token("valid_token")
    assert result["uid"] == "test_uid"

@patch("app.core.security.id_token.verify_firebase_token")
def test_verify_token_invalid(mock_verify):
    mock_verify.side_effect = ValueError("Token expired")
    with pytest.raises(UnauthorizedError) as exc_info:
        verify_firebase_id_token("invalid_token")
    assert exc_info.value.status_code == 401
    assert "Invalid or expired token" in str(exc_info.value)
