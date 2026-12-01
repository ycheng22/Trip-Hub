from google.cloud import firestore
from app.core.config import settings

_db = None

def get_db() -> firestore.Client:
    global _db
    if _db is None:
        if settings.gcp_project_id == "dummy":
            # For testing with mock
            return None
        _db = firestore.Client(project=settings.gcp_project_id, database=settings.firestore_database)
    return _db
