"""Shared outbound HTTP client: 5s connect / 10s total timeout, max 2 retries."""
import logging
from typing import Optional

import httpx

logger = logging.getLogger(__name__)

_client = httpx.AsyncClient(timeout=httpx.Timeout(10.0, connect=5.0), follow_redirects=True)
_MAX_RETRIES = 2


class UpstreamUnavailable(Exception):
    """Raised when an external data source cannot be reached or keeps failing."""


async def get_with_retry(url: str, params: Optional[dict] = None) -> httpx.Response:
    last_error: Optional[Exception] = None
    for attempt in range(_MAX_RETRIES + 1):
        try:
            response = await _client.get(url, params=params)
            if response.status_code >= 500:
                last_error = UpstreamUnavailable(f"upstream status {response.status_code}")
                continue
            response.raise_for_status()
            return response
        except httpx.TransportError as e:
            last_error = e
        except httpx.HTTPStatusError as e:
            raise UpstreamUnavailable(f"upstream status {e.response.status_code}") from e
    logger.warning("Upstream unavailable after retries", extra={"error_type": type(last_error).__name__})
    raise UpstreamUnavailable(str(last_error))
