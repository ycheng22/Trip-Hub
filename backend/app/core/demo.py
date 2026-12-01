"""Demo (anonymous) visitors: who they are and when their data expires."""
from contextvars import ContextVar
from datetime import datetime, timedelta, timezone
from typing import Any, Dict

DEMO_TTL = timedelta(days=7)

is_demo_ctx: ContextVar[bool] = ContextVar("is_demo", default=False)


def is_demo() -> bool:
    return is_demo_ctx.get()


def expiry_fields() -> Dict[str, Any]:
    """Merged into every document a demo visitor creates. Stays a datetime (native Firestore
    Timestamp): the TTL policy ignores ISO strings."""
    if not is_demo():
        return {}
    return {"expireAt": datetime.now(timezone.utc) + DEMO_TTL}
