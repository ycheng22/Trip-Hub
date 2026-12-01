import time
import logging
from typing import Dict, Any
from app.repositories.firestore_client import get_db

logger = logging.getLogger(__name__)

class ConfigService:
    def __init__(self):
        self._cache: Dict[str, Any] = {}
        self._cache_expiry: float = 0
        self._cache_ttl = 300  # 5 minutes

    def get_kill_switch_config(self) -> Dict[str, bool]:
        now = time.time()
        if self._cache and now < self._cache_expiry:
            return self._cache

        db = get_db()
        doc_ref = db.collection("config").document("killSwitch")
        snapshot = doc_ref.get()
        
        if snapshot.exists:
            config = snapshot.to_dict()
        else:
            config = {
                "aiEnabled": True,
                "weatherEnabled": True,
                "faaEnabled": True,
                "demoEnabled": True
            }
            # Optional: initialize it in DB if it doesn't exist
            # doc_ref.set(config)

        self._cache = config
        self._cache_expiry = now + self._cache_ttl
        return self._cache

    @property
    def is_ai_enabled(self) -> bool:
        return self.get_kill_switch_config().get("aiEnabled", True)

    @property
    def is_weather_enabled(self) -> bool:
        return self.get_kill_switch_config().get("weatherEnabled", True)

    @property
    def is_faa_enabled(self) -> bool:
        return self.get_kill_switch_config().get("faaEnabled", True)

    @property
    def is_demo_enabled(self) -> bool:
        return self.get_kill_switch_config().get("demoEnabled", True)

config_service = ConfigService()
