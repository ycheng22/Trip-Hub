import logging
import json
from contextvars import ContextVar
from datetime import datetime
import hashlib
from typing import Any

# Context variables for logging
request_id_ctx_var: ContextVar[str | None] = ContextVar("request_id", default=None)
uid_ctx_var: ContextVar[str | None] = ContextVar("uid", default=None)

class SanitizedJSONFormatter(logging.Formatter):
    def format(self, record: logging.LogRecord) -> str:
        uid = uid_ctx_var.get()
        hashed_uid = hashlib.sha256(uid.encode()).hexdigest()[:12] if uid else None

        log_data: dict[str, Any] = {
            "timestamp": datetime.fromtimestamp(record.created).isoformat() + "Z",
            "level": record.levelname,
            "message": record.getMessage(),
            "request_id": request_id_ctx_var.get(),
            "uid_hash": hashed_uid,
            "logger": record.name,
        }

        if hasattr(record, "path"):
            log_data["path"] = record.path
        if hasattr(record, "status_code"):
            log_data["status_code"] = record.status_code
        if hasattr(record, "latency"):
            log_data["latency"] = record.latency

        if record.exc_info:
            log_data["exception"] = self.formatException(record.exc_info)

        return json.dumps(log_data)

def setup_logging(level_name: str) -> None:
    # Remove all existing handlers
    for handler in logging.root.handlers[:]:
        logging.root.removeHandler(handler)

    handler = logging.StreamHandler()
    handler.setFormatter(SanitizedJSONFormatter())
    
    level = getattr(logging, level_name.upper(), logging.INFO)
    logging.root.setLevel(level)
    logging.root.addHandler(handler)
    
    # Also apply to uvicorn loggers
    for logger_name in ("uvicorn", "uvicorn.access", "uvicorn.error", "fastapi"):
        logger = logging.getLogger(logger_name)
        logger.handlers = []
        logger.addHandler(handler)
        logger.setLevel(level)
        logger.propagate = False

logger = logging.getLogger("triphub")
