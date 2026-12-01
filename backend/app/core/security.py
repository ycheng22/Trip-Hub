import time
from typing import Any, Dict
from google.oauth2 import id_token
from google.auth.transport import requests
from .config import settings
from .errors import UnauthorizedError
import logging
import firebase_admin
from firebase_admin import credentials

logger = logging.getLogger("triphub.security")
request_adapter = requests.Request()

# Initialize Firebase Admin if not already initialized
if not firebase_admin._apps:
    try:
        cred = credentials.ApplicationDefault()
        firebase_admin.initialize_app(cred, {'projectId': settings.firebase_project_id})
    except Exception as e:
        logger.warning(f"Could not initialize Firebase Admin SDK with ApplicationDefault credentials: {e}")
        firebase_admin.initialize_app(options={'projectId': settings.firebase_project_id})


def verify_firebase_id_token(token: str) -> Dict[str, Any]:
    try:
        # Check against Google's public keys
        decoded_token = id_token.verify_firebase_token(
            token,
            request_adapter,
            audience=settings.firebase_project_id
        )
        return decoded_token
    except ValueError as e:
        logger.warning(f"Invalid Firebase ID Token: {e}")
        print(f"Token verification error details: {e}")
        raise UnauthorizedError(message=f"Invalid or expired token: {e}")
