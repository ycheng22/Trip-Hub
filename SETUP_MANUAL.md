# TripHub — Setup Manual (Manual Steps)

This document covers every step that must be performed **by a human** in a browser console, terminal, or IDE. Each step states exactly where to go, what to do, what it produces, and where to put the output.

> **Convention:** Placeholder values in config files use the format `<PLACEHOLDER_NAME>`. Replace each one with the real value obtained from the corresponding step.

---

## Table of Contents

1. [M1 — Create Firebase Project &amp; Register Android App](#m1--create-firebase-project--register-android-app)
2. [M2 — Enable Auth Providers](#m2--enable-auth-providers)
3. [M3 — Obtain &amp; Register SHA Fingerprints](#m3--obtain--register-sha-fingerprints)
4. [M4 — Create Firestore Database (Native Mode)](#m4--create-firestore-database-native-mode)
5. [M5 — Lock Firestore Security Rules](#m5--lock-firestore-security-rules)
6. [M6 — Enable GCP APIs](#m6--enable-gcp-apis)
7. [M7 — Create Backend Service Account &amp; Configure ADC](#m7--create-backend-service-account--configure-adc)
8. [M8 — Set Backend Environment Variables](#m8--set-backend-environment-variables)
9. [M9 — Local FastAPI Smoke Test](#m9--local-fastapi-smoke-test)
10. [M10 — Docker Build &amp; Deploy to Cloud Run](#m10--docker-build--deploy-to-cloud-run)
11. [M11 — Back-fill Cloud Run URL into Flutter Config](#m11--back-fill-cloud-run-url-into-flutter-config)
12. [M12 — Set GCP Budget Alert](#m12--set-gcp-budget-alert)
13. [M13 — Verify Android Configuration](#m13--verify-android-configuration)

---

## M1 — Create Firebase Project & Register Android App

### Where

[Firebase Console](https://console.firebase.google.com/)

### Steps

1. Click **Add project**.
2. Project name: `TripHub` (or any name; the Project ID is what matters).
3. Disable Google Analytics (optional for Sprint 1).
4. Click **Create project**. Wait for provisioning.
5. Note down the **Project ID** (visible on the project settings page). Example: `triphub-abc12`.

#### Register Android App

6. In the Firebase project, click **Add app → Android**.
7. **Android package name:** `com.triphub.app`
8. **App nickname:** `TripHub Android`
9. Skip the SHA-1 for now (we'll add it in M3).
10. Click **Register app**.
11. **Download `google-services.json`**.
12. Place the file at: `app/android/app/google-services.json`.

### Produces

- Firebase Project ID → put in `backend/.env` as `GCP_PROJECT_ID` and `FIREBASE_PROJECT_ID`
- `google-services.json` → place at `app/android/app/google-services.json`

### Verify

```bash
# File exists and contains your project ID
cat app/android/app/google-services.json | grep project_id
```

### Placeholder in `.env.example`

```
GCP_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>
FIREBASE_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>
```

---

## M2 — Enable Auth Providers

### Where

[Firebase Console → Authentication → Sign-in method](https://console.firebase.google.com/project/_/authentication/providers)

### Steps

1. Open your TripHub project in Firebase Console.
2. Go to **Authentication** (left sidebar) → **Sign-in method** tab.
3. Click **Add new provider**.

#### Google Sign-In

4. Select **Google**.
5. Toggle **Enable**.
6. Set a **Project support email** (your email).
7. Click **Save**.

#### Email/Password

8. Click **Add new provider** again.
9. Select **Email/Password**.
10. Toggle **Enable** for Email/Password (leave "Email link" disabled).
11. Click **Save**.

### Verify

- The **Sign-in method** tab shows both **Google** and **Email/Password** as **Enabled**.

---

## M3 — Obtain & Register SHA Fingerprints

### Where

Terminal (for obtaining) → Firebase Console (for registering)

### Steps

#### Get debug SHA-1 & SHA-256

On **Windows** (default debug keystore):

```powershell
keytool -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
```

On **macOS/Linux**:

```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

Copy the **SHA1** and **SHA256** values from the output.

#### Get release SHA-1 & SHA-256 (when you have a release keystore)

```bash
keytool -list -v -keystore /path/to/release.keystore -alias <your-alias>
```

> For Sprint 1, debug fingerprints are sufficient.

#### Register in Firebase

1. Go to [Firebase Console → Project Settings → Your apps → Android app](https://console.firebase.google.com/project/_/settings/general).
2. Scroll to your Android app (`com.triphub.app`).
3. Click **Add fingerprint**.
4. Paste the **SHA-1** (debug). Click **Save**.
5. Click **Add fingerprint** again.
6. Paste the **SHA-256** (debug). Click **Save**.
7. **Re-download `google-services.json`** (it now contains the OAuth client ID for Google Sign-In).
8. Replace the file at `app/android/app/google-services.json` with the new one.

### Verify

- Firebase Console shows 2 fingerprints under your Android app.
- The new `google-services.json` has an `oauth_client` section with `client_type: 3` entry.

---

## M4 — Create Firestore Database (Native Mode)

### Where

[Firebase Console → Firestore Database](https://console.firebase.google.com/project/_/firestore)

### Steps

1. Click **Create database**.
2. Select **Native mode** (NOT Datastore mode — this is irreversible).
3. Choose a location:
   - Recommended: **us-east1** (single-region, lower cost) or **nam5** (multi-region US).
   - ⚠️ Location cannot be changed after creation.
4. Click **Create**.
5. Note the database ID. For the default database, it is `(default)`.

### Produces

- `FIRESTORE_DATABASE` value → put in `backend/.env`. Use `(default)` unless you created a named database.

### Placeholder in `.env.example`

```
FIRESTORE_DATABASE=(default)
```

### Verify

- Firestore Console shows an empty database in Native mode.

---

## M5 — Lock Firestore Security Rules

### Where

[Firebase Console → Firestore → Rules](https://console.firebase.google.com/project/_/firestore/rules)

### Steps

1. Replace the default rules with:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

2. Click **Publish**.

### Why

The client app must **never** directly read/write Firestore. All access is through the backend service account.

### Verify

- Try reading any collection from the Firebase Console "Data" tab — it should work (console uses admin access).
- If you tried from a client SDK, it would be denied.

---

## M6 — Enable GCP APIs

### Where

Terminal with `gcloud` CLI, or [GCP Console → APIs &amp; Services](https://console.cloud.google.com/apis/library)

### Steps

```bash
# Set your project
gcloud config set project <YOUR_FIREBASE_PROJECT_ID>

# Enable required APIs
gcloud services enable \
  run.googleapis.com \
  artifactregistry.googleapis.com \
  cloudbuild.googleapis.com \
  firestore.googleapis.com \
  iam.googleapis.com \
  iamcredentials.googleapis.com
```

### Verify

```bash
gcloud services list --enabled | grep -E "run|artifact|cloudbuild|firestore|iam"
```

All five should appear.

---

## M7 — Secret Manager & API Key Rotation

We strictly fetch the `GEMINI_API_KEY` from Google Cloud Secret Manager in production. Never commit `.env`.

### Initial Setup
1. Go to [Secret Manager](https://console.cloud.google.com/security/secret-manager).
2. Click **Create Secret**.
3. Name: `GEMINI_API_KEY`.
4. Secret value: Paste your AI Studio Gemini API Key.
5. Click **Create secret**.

### Grant Access to Cloud Run
Ensure your Cloud Run service account has `roles/secretmanager.secretAccessor`:
```bash
gcloud projects add-iam-policy-binding <YOUR_GCP_PROJECT_ID> \
    --member="serviceAccount:<YOUR_PROJECT_NUMBER>-compute@developer.gserviceaccount.com" \
    --role="roles/secretmanager.secretAccessor"
```

### Rotation Steps
1. Generate a new API Key in Google AI Studio.
2. Go to Secret Manager and select `GEMINI_API_KEY`.
3. Click **New Version** and paste the new key.
4. If your Cloud Run service is mapped to `latest`, you must trigger a new revision of Cloud Run to pull the new secret into the environment:
   ```bash
   gcloud run services update triphub-backend --region us-east1 --update-env-vars REVISION_TRIGGER=$(date +%s)
   ```
5. Verify the new key is working, then disable or delete the old version in Secret Manager.


## M7 — Create Backend Service Account & Configure ADC

### Where

Terminal with `gcloud` CLI

### Steps

#### Create the service account

```bash
gcloud iam service-accounts create triphub-backend \
  --display-name="TripHub Backend" \
  --project=<YOUR_FIREBASE_PROJECT_ID>
```

#### Grant minimum permissions

```bash
# Firestore access
gcloud projects add-iam-policy-binding <YOUR_FIREBASE_PROJECT_ID> \
  --member="serviceAccount:triphub-backend@<YOUR_FIREBASE_PROJECT_ID>.iam.gserviceaccount.com" \
  --role="roles/datastore.user"
```

#### For local development: use Application Default Credentials (ADC)

```bash
gcloud auth application-default login
```

This creates credentials at `~/.config/gcloud/application_default_credentials.json`.
The backend code uses `google.cloud.firestore.Client()` which automatically picks up ADC.

> **Note:** For local development, ADC uses your personal Google account which already has Owner/Editor on the project. For production (Cloud Run), the service account is attached to the Cloud Run service directly (see M10).

### Verify

```bash
# Should succeed if ADC is configured correctly
python -c "from google.cloud import firestore; db = firestore.Client(project='<YOUR_FIREBASE_PROJECT_ID>'); print(list(db.collections()))"
```

---

## M8 — Set Backend Environment Variables

### Where

Terminal / text editor

### Steps

1. Copy the example env file:

```bash
cd backend
cp .env.example .env
```

2. Fill in all values in `backend/.env`:

```dotenv
# === GCP / Firebase ===
GCP_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>
FIREBASE_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>
FIRESTORE_DATABASE=(default)

# === App ===
ENV=development
LOG_LEVEL=INFO
HOST=0.0.0.0
PORT=8000

# === Cloud Run URL (filled after M10) ===
# CLOUD_RUN_URL=<filled after deployment>
```

### Verify

```bash
# From the backend directory
cat .env | head
```

All `<...>` placeholders should be replaced with real values.

---

## M9 — Local FastAPI Smoke Test

### Where

Terminal

### Steps

#### Start the backend

```bash
cd backend
pip install -e ".[dev]"
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

#### Test health endpoint (no auth required)

```bash
curl http://localhost:8000/healthz
# Expected: {"status":"ok"}
```

#### Test with a real Firebase ID Token

1. Get a token. Easiest method — use the Firebase Auth REST API:

```bash
# Email/Password sign-in (create a test user in Firebase Console first)
curl -X POST "https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=<FIREBASE_WEB_API_KEY>" \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"testpassword123","returnSecureToken":true}'
```

The response contains `idToken`. Copy it.

> **Where to find `FIREBASE_WEB_API_KEY`:** Firebase Console → Project Settings → General → Web API Key.

2. Call a protected endpoint:

```bash
curl -H "Authorization: Bearer <ID_TOKEN>" http://localhost:8000/api/v1/trips
# Expected: {"data":[],"count":0} or similar empty list
```

### Verify

- Health returns 200.
- Protected endpoint with valid token returns 200 with empty data.
- Protected endpoint without token returns 401.
- Backend logs show requestId, path, status — no field values or tokens.

---

## M10 — Docker Build & Deploy to Cloud Run

### Where

Terminal with `gcloud` CLI

### Steps

#### Build and push using Cloud Build

```bash
cd backend

# Build and deploy in one command
gcloud run deploy triphub-backend \
  --source=. \
  --project=<YOUR_FIREBASE_PROJECT_ID> \
  --region=us-east1 \
  --platform=managed \
  --allow-unauthenticated \
  --service-account=triphub-backend@<YOUR_FIREBASE_PROJECT_ID>.iam.gserviceaccount.com \
  --set-env-vars="GCP_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>,FIREBASE_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>,FIRESTORE_DATABASE=(default),ENV=production,LOG_LEVEL=INFO" \
  --min-instances=0 \
  --max-instances=2 \
  --memory=512Mi \
  --cpu=1 \
  --port=8000
```

> `--source=.` uses Cloud Build to build the Docker image from the Dockerfile and push to Artifact Registry automatically.

#### Note the Service URL

After deployment, the CLI prints:

```
Service URL: https://triphub-backend-xxxxx-ue.a.run.app
```

**Copy this URL.**

### Verify

```bash
curl https://triphub-backend-xxxxx-ue.a.run.app/healthz
# Expected: {"status":"ok"}
```

---

## M11 — Back-fill Cloud Run URL into Flutter Config

### Where

Text editor

### Steps

1. Open `app/lib/core/env.dart`.
2. Set the production API base URL:

```dart
class Env {
  // Development: local backend
  static const String devApiBaseUrl = 'http://10.0.2.2:8000';  // Android emulator
  // static const String devApiBaseUrl = 'http://localhost:8000';  // iOS simulator / web

  // Production: Cloud Run
  static const String prodApiBaseUrl = '<YOUR_CLOUD_RUN_URL>';  // e.g. https://triphub-backend-xxxxx-ue.a.run.app
}
```

3. Replace `<YOUR_CLOUD_RUN_URL>` with the URL from M10.

### Verify

- Run the Flutter app pointing to production and confirm the health check passes.

---

## M12 — Set GCP Budget Alert

### Where

[GCP Console → Billing → Budgets &amp; alerts](https://console.cloud.google.com/billing)

### Steps

1. Select your billing account.
2. Click **Budgets & alerts** → **Create budget**.
3. Budget name: `TripHub Monthly`
4. Target amount: **$5.00** per month.
5. Set alert thresholds at **50%**, **90%**, **100%**.
6. Notification recipients: your email.
7. Click **Finish**.

### Verify

- The budget appears in the Budgets list.

---

## M13 — Verify Android Configuration

### Where

File system / text editor

### Steps

Check the following files are consistent:

#### 1. Package name consistency

All of these must use `com.triphub.app`:

- `app/android/app/build.gradle.kts` (or `build.gradle`): `applicationId "com.triphub.app"`
- `app/android/app/src/main/AndroidManifest.xml`: `package="com.triphub.app"`
- `app/android/app/google-services.json`: `"package_name": "com.triphub.app"`

#### 2. minSdkVersion

In `app/android/app/build.gradle.kts`:

```kotlin
android {
    defaultConfig {
        minSdk = 23  // Required for Firebase Auth + Google Sign-In
    }
}
```

> If using `build.gradle` (Groovy), it's `minSdkVersion 23`.

#### 3. Internet permission

In `app/android/app/src/main/AndroidManifest.xml`, ensure:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

> Flutter projects include this by default in the debug manifest, but verify it's in the main manifest too.

#### 4. `google-services.json` is present

```bash
ls app/android/app/google-services.json
```

#### 5. Signing config

For debug builds, Android Studio uses the default debug keystore automatically. For release builds, you'll need to configure signing in `build.gradle.kts` (not required for Sprint 1).

### Verify

```bash
cd app
flutter build apk --debug
# Should complete without errors
```

---

## Environment Files Reference

### `backend/.env.example`

```dotenv
# === GCP / Firebase ===
GCP_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>
FIREBASE_PROJECT_ID=<YOUR_FIREBASE_PROJECT_ID>
FIRESTORE_DATABASE=(default)

# === App ===
ENV=development
LOG_LEVEL=INFO
HOST=0.0.0.0
PORT=8000
```

### `app/lib/core/env.dart` placeholders

```dart
static const String prodApiBaseUrl = '<YOUR_CLOUD_RUN_URL>';
```

### Files that must NEVER be committed (in `.gitignore`)

- `app/android/app/google-services.json`
- `backend/.env`
- Any `*-service-account.json` or `*-credentials.json`
- `backend/.env.local`


---

## M14 — Apply for Model API Key & Setup Limits

### Where
[Google AI Studio](https://aistudio.google.com/) for Gemini, or OpenAI platform.

### Steps
1. Create/Sign in to Google AI Studio.
2. Click "Get API key" and create an API key in your project `triphub-yc` (or a dedicated project).
3. **Important:** Go to the Google Cloud Console for the project linked to your API key, search for "Generative Language API", and go to Quotas. Set a daily limit of 20 requests per user (or set a strict budget) to prevent abuse.
4. Copy the API key.

### Produces
- API Key -> used in M15 and M17.

---

## M15 — Store API Key in GCP Secret Manager

### Where
[GCP Secret Manager](https://console.cloud.google.com/security/secret-manager)

### Steps
1. Make sure you are in the `triphub-yc` project.
2. Click **Create Secret**.
3. Name: `GEMINI_API_KEY`.
4. Secret value: paste your API key from M14.
5. Click **Create**.
6. (Optional) If you also want to set up the fallback model, create `OPENAI_API_KEY` similarly.

### Produces
- Secret in Secret Manager (used by Cloud Run in M16).

---

## M16 — Mount Secret to Cloud Run

### Where
Terminal with `gcloud` CLI

### Steps
1. Grant your Cloud Run service account (`triphub-backend@triphub-yc.iam.gserviceaccount.com`) access to the secret:
```bash
gcloud secrets add-iam-policy-binding GEMINI_API_KEY \
  --member="serviceAccount:triphub-backend@triphub-yc.iam.gserviceaccount.com" \
  --role="roles/secretmanager.secretAccessor"
```
2. Next time you deploy Cloud Run (M10 equivalent), you will need to map this secret to an environment variable in the container:
```bash
gcloud run deploy triphub-backend ... --update-secrets="GEMINI_API_KEY=GEMINI_API_KEY:latest,OPENAI_API_KEY=OPENAI_API_KEY:latest"
```

---

## M17 — Local Dev Environment Variable Injection

### Where
Terminal / Text Editor (`backend/.env`)

### Steps
1. Open `backend/.env`.
2. Add the following keys:
```dotenv
AI_MODEL=gpt-4o-mini
GEMINI_API_KEY=<OPTIONAL_GEMINI_API_KEY>
OPENAI_API_KEY=<YOUR_OPENAI_API_KEY_FROM_M14>
AI_TIMEOUT_SECONDS=45
MAX_AI_CALLS_PER_USER_PER_DAY=20
```
3. Restart your local `uvicorn` backend server.

### Verify
```bash
python -c "from app.core.config import settings; print(settings.ai_model)"
```
Should output `gpt-4o-mini`.
