from pydantic_settings import BaseSettings, SettingsConfigDict

class Settings(BaseSettings):
    gcp_project_id: str = "dummy"
    firebase_project_id: str = "dummy"
    firestore_database: str = "(default)"
    
    env: str = "development"
    log_level: str = "INFO"
    host: str = "0.0.0.0"
    port: int = 8000
    cloud_run_url: str = ""
    # Web origins allowed to call the API (comma separated). localhost is always allowed for dev.
    cors_origins: str = "https://triphub.vectorlab.me"

    # === AI Settings ===
    ai_model: str = "gpt-4o-mini"
    gemini_api_key: str = ""
    openai_api_key: str = ""
    ai_timeout_seconds: int = 90
    max_ai_calls_per_user_per_day: int = 20
    # Everyone together, demo included: the hard ceiling on AI cost.
    max_ai_calls_per_day: int = 200

    # === Public demo caps ===
    demo_ai_calls_per_user_per_day: int = 3
    demo_ai_calls_per_day: int = 50
    demo_seeds_per_day: int = 200

    model_config = SettingsConfigDict(env_file=".env", env_file_encoding="utf-8", extra="ignore")

settings = Settings()
