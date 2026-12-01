import uuid
import logging
from fastapi import APIRouter, File, UploadFile, Form, Request
from typing import Optional
from app.core.errors import AppError

from app.schemas.extraction import FlightExtractionResult
from app.services.ai.model_client import get_model_client
from app.services.ai.pii_scanner import scan_and_redact
from app.services.time_resolver import resolve_time

logger = logging.getLogger(__name__)
router = APIRouter()

@router.post("/trips/{trip_id}/flights/extract", response_model=FlightExtractionResult)
async def extract_flight_info(
    trip_id: str,
    request: Request,
    file: UploadFile = File(...),
    card_type: str = Form(...),
):
    """
    Extracts flight information from an uploaded image.
    Supports single flight and round-trip (multi-flight) itineraries.
    Does NOT save to the database.
    Returns the parsed and sanitized draft.

    Optional form fields (direction, op_id) are read manually from the
    multipart body to work around a FastAPI 0.141+ issue where optional
    Form() parameters are still treated as required.
    """
    # Read optional form fields from the parsed multipart body
    form = await request.form()
    direction = form.get("direction")
    op_id = form.get("op_id")

    # 1. Validate image
    if not file.content_type.startswith("image/"):
        raise AppError(status_code=400, code="INVALID_FILE_TYPE", message="Uploaded file must be an image.")
    
    image_bytes = await file.read()
    if len(image_bytes) > 5 * 1024 * 1024:
        raise AppError(status_code=400, code="FILE_TOO_LARGE", message="Image is too large. Max 5MB.")

    extraction_run_id = str(uuid.uuid4())
    logger.info(f"[{extraction_run_id}] Starting extraction for trip {trip_id}, direction {direction}")

    from app.services.config_service import config_service
    if not config_service.is_ai_enabled:
        raise AppError(status_code=503, code="SERVICE_UNAVAILABLE", message="The AI feature is temporarily unavailable.")

    # 2. Quota Check
    from app.services.ai.quota_service import quota_service
    uid = request.state.uid
    is_demo = request.state.is_demo
    if is_demo:
        if not quota_service.check_and_increment_demo_quota(uid):
            raise AppError(status_code=429, code="QUOTA_EXCEEDED", message="Demo AI limit reached today, try the manual form.")
    elif not quota_service.check_and_increment_quota(uid):
        raise AppError(status_code=429, code="QUOTA_EXCEEDED", message="Daily AI scan limit reached. You can fill the form in manually.")

    # 3. Call AI model
    client = get_model_client()
    try:
        raw_result_dict = await client.extract_flight(image_bytes, file.content_type)
    except Exception as e:
        logger.error(f"[{extraction_run_id}] Extraction failed: {e}")
        # Rollback quota since we failed (demo quota is never refunded: failed calls cost money too)
        if not is_demo:
            quota_service.rollback_quota(uid)
        # Return an empty result with the run ID if it fails, so frontend can show failure UI
        return FlightExtractionResult(extractionRunId=extraction_run_id)

    # 3. Apply PII Scanner (Redaction)
    sanitized_dict = scan_and_redact(raw_result_dict)
    
    # 4. Parse into schema
    try:
        extraction_result = FlightExtractionResult(**sanitized_dict)
    except Exception as e:
        logger.error(f"[{extraction_run_id}] Failed to parse AI output into schema: {e}")
        return FlightExtractionResult(extractionRunId=extraction_run_id)
        
    extraction_result.extractionRunId = extraction_run_id

    # 5. Resolve times for all segments in extraction_result.flights
    if extraction_result.flights:
        for segment in extraction_result.flights:
            if segment.scheduledDepartLocalText and segment.scheduledDepartLocalText.value and segment.departureAirportIata and segment.departureAirportIata.value:
                segment.resolvedDepartureTime = resolve_time(segment.scheduledDepartLocalText.value, segment.departureAirportIata.value)
            if segment.scheduledArriveLocalText and segment.scheduledArriveLocalText.value and segment.arrivalAirportIata and segment.arrivalAirportIata.value:
                segment.resolvedArrivalTime = resolve_time(segment.scheduledArriveLocalText.value, segment.arrivalAirportIata.value)

    # 6. Resolve times for top-level flight
    dep_text_obj = extraction_result.scheduledDepartLocalText
    dep_airport_obj = extraction_result.departureAirportIata
    
    if dep_text_obj and dep_text_obj.value and dep_airport_obj and dep_airport_obj.value:
        extraction_result.resolvedDepartureTime = resolve_time(dep_text_obj.value, dep_airport_obj.value)

    arr_text_obj = extraction_result.scheduledArriveLocalText
    arr_airport_obj = extraction_result.arrivalAirportIata
    
    if arr_text_obj and arr_text_obj.value and arr_airport_obj and arr_airport_obj.value:
        extraction_result.resolvedArrivalTime = resolve_time(arr_text_obj.value, arr_airport_obj.value)

    # 7. Explicit Memory Cleanup (Zero Retention Assertion)
    del image_bytes
    del raw_result_dict
    del sanitized_dict

    logger.info(f"[{extraction_run_id}] Extraction complete with {len(extraction_result.flights or [])} segments.")
    return extraction_result
