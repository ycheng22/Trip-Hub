import base64
import json
import logging
import asyncio
from abc import ABC, abstractmethod
from typing import Dict, Any

from app.core.config import settings
from app.schemas.extraction import FlightExtractionResult
from app.services.ai.prompts import FLIGHT_EXTRACTION_PROMPT

logger = logging.getLogger(__name__)

class ModelClient(ABC):
    @abstractmethod
    async def extract_flight(self, image_bytes: bytes, mime_type: str) -> Dict[str, Any]:
        pass

class GeminiClient(ModelClient):
    def __init__(self):
        from google import genai
        from google.genai import types
        self.client = genai.Client(api_key=settings.gemini_api_key)
        self.types = types

    async def extract_flight(self, image_bytes: bytes, mime_type: str) -> Dict[str, Any]:
        # Run synchronously in an executor as the SDK might be blocking for async operations in some cases
        # or use standard async wrapper
        loop = asyncio.get_event_loop()
        
        def _call():
            config = self.types.GenerateContentConfig(
                response_mime_type="application/json",
                response_schema=FlightExtractionResult.model_json_schema()
            )
            
            # Construct the parts
            image_part = self.types.Part.from_bytes(
                data=image_bytes,
                mime_type=mime_type
            )
            text_part = self.types.Part.from_text(text=FLIGHT_EXTRACTION_PROMPT)
            
            response = self.client.models.generate_content(
                model=settings.ai_model,
                contents=[image_part, text_part],
                config=config
            )
            return response.text

        try:
            # Enforce the overall timeout set in config (e.g. 15s)
            result_text = await asyncio.wait_for(loop.run_in_executor(None, _call), timeout=settings.ai_timeout_seconds)
            return json.loads(result_text)
        except asyncio.TimeoutError:
            logger.error("Gemini API call timed out")
            raise
        except Exception as e:
            logger.error(f"Gemini API call failed: {e}")
            raise

class OpenAIClient(ModelClient):
    def __init__(self):
        from openai import AsyncOpenAI
        self.client = AsyncOpenAI(api_key=settings.openai_api_key)

    async def extract_flight(self, image_bytes: bytes, mime_type: str) -> Dict[str, Any]:
        import base64
        base64_image = base64.b64encode(image_bytes).decode('utf-8')
        
        try:
            response = await asyncio.wait_for(
                self.client.beta.chat.completions.parse(
                    model=settings.ai_model,
                    messages=[
                        {
                            "role": "user",
                            "content": [
                                {"type": "text", "text": FLIGHT_EXTRACTION_PROMPT},
                                {
                                    "type": "image_url",
                                    "image_url": {
                                        "url": f"data:{mime_type};base64,{base64_image}"
                                    }
                                }
                            ]
                        }
                    ],
                    response_format=FlightExtractionResult,
                ),
                timeout=settings.ai_timeout_seconds
            )
            return json.loads(response.choices[0].message.content)
        except asyncio.TimeoutError:
            logger.error("OpenAI API call timed out")
            raise
        except Exception as e:
            logger.error(f"OpenAI API call failed: {e}")
            raise

def get_model_client() -> ModelClient:
    if "gemini" in settings.ai_model.lower():
        return GeminiClient()
    else:
        return OpenAIClient()
