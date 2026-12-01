# TripHub Backend 🚀

FastAPI backend service for TripHub providing secure, idempotent REST APIs backed by Google Cloud Firestore.

## Tech Stack
- **Framework**: FastAPI (Python 3.12)
- **Database**: Google Cloud Firestore (Native mode, server-side only)
- **Auth**: Firebase Authentication (ID Token verification)
- **Hosting**: Google Cloud Run (Serverless)

## Quick Start

### 1. Setup Virtual Environment
```powershell
python -m venv venv
.\venv\Scripts\activate
pip install -e ".[dev]"
```

### 2. Configure Environment
Create `.env` using `.env.example`:
```dotenv
GCP_PROJECT_ID=triphub-***
FIREBASE_PROJECT_ID=triphub-***
FIRESTORE_DATABASE=(default)
ENV=development
LOG_LEVEL=INFO
HOST=0.0.0.0
PORT=8000
CLOUD_RUN_URL=https://triphub-backend-***.us-east1.run.app
```

### 3. Local Run & Tests
```powershell
# Authenticate for local Firestore access
gcloud auth application-default login

# Start local server
.\venv\Scripts\uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Run unit tests
.\venv\Scripts\pytest

# Run integration smoke test with a valid Firebase ID Token
.\venv\Scripts\python tests\integration\test_smoke.py "<FIREBASE_ID_TOKEN>"
```
