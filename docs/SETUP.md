> Setup and deploy guide (moved from the old README). Start at the [README](../README.md) for the overview.

# TripHub ✈️

**TripHub** is a modern, cross-platform intelligent travel itinerary management application. Built with a **Flutter** mobile client and a **FastAPI** backend hosted on **Google Cloud Run** with **Cloud Firestore**, TripHub streamlines travel organization with multimodal AI ticket extraction, offline-first local caching, multi-timezone handling, and rich interactive travel cards.

---

## 🏛️ System Architecture

```mermaid
graph TD
    Client["Flutter Mobile Client<br/>(Android / iOS / Desktop)"]
    LocalDB["Local SQLite / Drift DB<br/>(Offline Cache & Reactive Streams)"]
    Backend["FastAPI Backend<br/>(Cloud Run Container)"]
    Auth["Firebase Authentication<br/>(Google Sign-In & Email)"]
    Firestore["Google Cloud Firestore<br/>(Server-side Only)"]
    AI["Multimodal Vision AI<br/>(Gemini 2.5 Flash / GPT-4o-mini)"]

    Client <-->|Reactive Stream (RxDart)| LocalDB
    Client -->|Firebase ID Token| Auth
    Client -->|REST API + Bearer Token + x-op-id| Backend
    Backend -->|Server-side ADC / IAM| Firestore
    Backend -->|Vision OCR & Structured JSON| AI
```

### Core Technology Stack

* **Mobile Client**: Flutter 3.x, Dart, Riverpod 2.x (code-gen with `@Riverpod(keepAlive: true)`), GoRouter, Drift (Type-safe SQLite ORM), RxDart, Dio, Retrofit, Freezed.
* **Backend**: Python 3.12, FastAPI, Pydantic v2, `google-cloud-firestore`, `google-auth`, `asyncio`, Uvicorn.
* **AI & Extraction Engine**: Google Gemini API (`gemini-2.5-flash` / `gemini-2.5-flash-lite`) and OpenAI API (`gpt-4o-mini`), Pydantic Structured Outputs (`FlightSegmentList`), PII Redaction Layer, OurAirports IATA-to-IANA Timezone Resolver.
* **Cloud & Infrastructure**: Google Cloud Run (Serverless Container), Google Cloud Firestore, Firebase Authentication, Cloud Build.

---

## 📱 User Interface (UI) Structure & Navigation Hierarchy

The application navigation is organized hierarchically with modal sheets and sub-routes for focused task workflows:

```mermaid
flowchart TD
    Login["🔐 Login Page (/login)"] -->|"Authenticated"| Home["🏠 Home Screen: My Trips (/)"]

    Home -->|"FAB (+)"| TripCreate["📝 Create Trip (/trips/new)"]
    Home -->|"Tap Trip Card"| TripDetail["✈️ Trip Details (/trips/:id)"]
    Home -->|"Delete Action"| DeleteTripModal["⚠️ Delete Trip Dialog"]

    TripDetail -->|"Edit Button"| TripEdit["📝 Edit Trip (/trips/:id/edit)"]
    TripDetail -->|"Share Button"| ShareDialog["📲 Native Share Sheet"]
    TripDetail -->|"FAB / Add Item"| AddItemModal["📑 Add to Itinerary Bottom Sheet"]

    TripDetail -->|"Tap Flight Card"| FlightForm["✈️ Flight Form (Edit)"]
    TripDetail -->|"Tap Hotel Card"| HotelForm["🏨 Hotel Form (Edit)"]
    TripDetail -->|"Tap Rental Card"| RentalForm["🚗 Car Rental Form (Edit)"]
    TripDetail -->|"Tap Parking Card"| ParkingForm["🅿️ Parking Form (Edit)"]
    TripDetail -->|"Tap Spot Card"| SpotForm["📍 Spot Form (Edit)"]

    AddItemModal -->|"Select Flight"| FlightFormNew["✈️ Flight Form (New + AI Scan)"]
    AddItemModal -->|"Select Hotel"| HotelFormNew["🏨 Hotel Form (New)"]
    AddItemModal -->|"Select Car Rental"| RentalFormNew["🚗 Car Rental Form (New)"]
    AddItemModal -->|"Select Parking"| ParkingFormNew["🅿️ Parking Form (New)"]
    AddItemModal -->|"Select Place/Spot"| SpotFormNew["📍 Spot Form (New)"]
```

### Screen Overview

| Route / Path        | Screen Component      | Description                                                                                           |
| :------------------ | :-------------------- | :---------------------------------------------------------------------------------------------------- |
| `/login`          | `LoginPage`         | User onboarding, Google Sign-In, and email authentication.                                            |
| `/`               | `TripListPage`      | Home dashboard displaying chronologically sorted trip cards with countdown badges.                    |
| `/trips/new`      | `TripFormPage`      | Create a new trip with destination, name, and departure/return dates.                                 |
| `/trips/:id`      | `TripDetailPage`    | Central hub featuring the hero card, live category count strip, and chronological itinerary timeline. |
| `/trips/:id/edit` | `TripFormPage`      | Edit trip destination, title, and date ranges.                                                        |
| *(Modal Sheet)*   | `FlightFormPage`    | Create/edit flight cards with AI camera/gallery boarding pass scan and dual-flight preview.           |
| *(Modal Sheet)*   | `HotelFormPage`     | Create/edit hotel reservations, amenities toggles, and check-in/out timestamps.                       |
| *(Modal Sheet)*   | `CarRentalFormPage` | Create/edit rental vehicle bookings, addresses, and pickup/return schedules.                          |
| *(Modal Sheet)*   | `ParkingFormPage`   | Create/edit airport/lot parking spots, daily rates, and shuttle dispatch info.                        |
| *(Modal Sheet)*   | `SpotFormPage`      | Create/edit destination attractions, places to visit, and custom notes.                               |

---

## ✨ Key Features & Capabilities

### 1. 🤖 Multimodal AI Ticket & Boarding Pass Extraction

* **Automated Semantic OCR**: Upload boarding pass photos or mobile screenshots directly from the camera or gallery. The backend leverages multimodal AI to parse airline codes, flight numbers, 6-character confirmation codes, seats, gates, terminals, and departure/arrival times in seconds.
* **Multi-Segment & Round-Trip Parsing**: Detects both departure and return legs from a single document.
* **Dual-Flight Preview Slider**: Users can review both flight legs side-by-side in an interactive tabbed preview. Clicking **"Save Both Flights"** creates two distinct, chronologically sorted flight cards in the trip timeline.
* **Human-in-the-Loop Verification**: Fields populated by AI are highlighted in **yellow** (`confirmedByUser = false`), allowing the traveler to verify or edit values before saving.
* **PII Defense Layer**: Sensitive personal details (e.g., passport strings, payment info) are sanitized and stripped prior to database storage.

### 2. 🕒 `TimeTriplet` Timezone Architecture

* Standardizes all travel timestamps across global destinations using `TimeTriplet`:
  $$
  \text{TimeTriplet} = \{\text{utcInstant},\ \text{ianaTimeZone},\ \text{rawLocalText},\ \text{confirmedByUser}\}
  $$
* Automatically maps airport IATA codes (e.g., `CLT`, `LGA`, `NRT`) to offline IANA timezones via an in-memory database of world airports, preventing timezone offset bugs when crossing time zones.

### 3. 📑 5 Specialized Travel Card Categories

* ✈️ **Flight Cards**: Route badges (`CLT ➔ LGA`), terminal, gate, seat, boarding group, confirmation code, and luggage status.
* 🏨 **Hotel Cards**: Check-in/out schedules, address, breakfast included, and free parking toggles.
* 🚗 **Car Rental Cards**: Agency name, vehicle model/class, pickup/drop-off locations and times.
* 🅿️ **Parking Cards**: Lot name, spot number/section, daily rate ($), and airport shuttle frequency/phone.
* 📍 **Spot / Attraction Cards**: Sightseeing locations, categories (restaurant, museum, viewpoint), custom notes, and "visited" toggles.

### 4. 📴 Offline-First & Resilient State Architecture

* **Drift Local Persistence**: Full offline itinerary viewing and editing powered by local SQLite tables with zero UI lag.
* **RxDart Reactive Combining**: Combines 5 distinct card streams (`Rx.combineLatest5`) into a single, real-time updated timeline.
* **Riverpod Lifecycle Hardening**: Core DAOs, repositories, and API clients utilize `@Riverpod(keepAlive: true)` to guarantee uninterrupted background persistence during screen transitions.
* **Idempotent Cloud Sync**: Mutations are protected with unique `x-op-id` headers and Firestore transactions to prevent duplicate submissions.
* **Plain-Text Itinerary Sharing**: Native OS share sheet integration that formats and exports a clean, shareable plain-text itinerary for friends and family.

---

## 🚀 Getting Started Locally

### Prerequisites

* [Flutter SDK](https://flutter.dev/docs/get-started/install) (v3.12+)
* [Python 3.12+](https://www.python.org/downloads/)
* [Google Cloud SDK (`gcloud`)](https://cloud.google.com/sdk/docs/install)
* [Android Studio](https://developer.android.com/studio) with Android Virtual Device (AVD)

---

### 1. Backend Setup & Run

#### A. Virtual Environment & Dependencies

```powershell
cd backend
python -m venv venv
.\venv\Scripts\activate
pip install -e ".[dev]"
```

#### B. Environment Configuration

Create `backend/.env`:

```dotenv
# === GCP / Firebase ===
GCP_PROJECT_ID=triphub-***
FIREBASE_PROJECT_ID=triphub-***
FIRESTORE_DATABASE=(default)

# === AI Configuration ===
AI_MODEL=gemini-2.5-flash-lite   # or gpt-4o-mini
GEMINI_API_KEY=your_gemini_api_key_here
OPENAI_API_KEY=your_openai_api_key_here

# === App Configuration ===
ENV=development
LOG_LEVEL=INFO
HOST=0.0.0.0
PORT=8000
CLOUD_RUN_URL=https://triphub-backend-ivmhdctgja-ue.a.run.app
```

#### C. Google Cloud ADC Login (for local Firestore access)

```powershell
gcloud auth application-default login
```

#### D. Start the Local Server

```powershell
.\venv\Scripts\uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

* **Health check**: `http://localhost:8000/healthz`
* **Interactive Swagger Docs**: `http://localhost:8000/docs`

#### E. Run Backend Test Suite

```powershell
.\venv\Scripts\pytest
```

---

### 2. Flutter Mobile Client Setup & Run

#### A. Install Dependencies & Generate Code

```powershell
cd app
flutter pub get
dart run build_runner build -d
```

#### B. Run Analyzer & Tests

```powershell
dart analyze
flutter test
```

#### C. Launch on Android Emulator

1. Start your Android Emulator (e.g. Pixel 8 / API 34).
2. Run:

```powershell
flutter run
```

*(On Android emulators, network calls automatically resolve `http://10.0.2.2:8000` to connect to your local FastAPI service).*

---

## ☁️ Cloud Deployment (Google Cloud Run)

To deploy the backend service container to Google Cloud Run:

```powershell
cd backend
gcloud run deploy triphub-backend `
  --source=. `
  --project=triphub-*** `
  --region=us-east1 `
  --platform=managed `
  --allow-unauthenticated `
  --service-account=triphub-backend@triphub-***.iam.gserviceaccount.com `
  --set-env-vars="GCP_PROJECT_ID=triphub-***,FIREBASE_PROJECT_ID=triphub-***,FIRESTORE_DATABASE=(default),ENV=production,LOG_LEVEL=INFO,AI_MODEL=gemini-2.5-flash-lite" `
  --set-secrets="GEMINI_API_KEY=gemini-api-key:latest" `
  --min-instances=0 `
  --max-instances=2 `
  --memory=512Mi `
  --cpu=1 `
  --port=8000
```

---

## 🚚 Automatic deploys

```mermaid
flowchart LR
    P["push to main"] -->|app/**| W["deploy-web.yml"] --> CF["Cloudflare Pages"]
    P -->|backend/**| B["deploy-backend.yml"] --> AR["Artifact Registry"] --> CR["Cloud Run"]
    B -. "Workload Identity (no stored key)" .-> CR
```

| Backend deploy access | Value |
|---|---|
| Identity pool / provider | `github` / `triphub`, accepts only this repo's `main` |
| Service account | `github-deploy`: `run.developer` on the service, `artifactregistry.writer` on the image repo, `serviceAccountUser` on the runtime account; no project-wide roles |
| Env vars, secrets | unchanged by a deploy; edit them in Cloud Run |

## 🌐 Web demo (Cloudflare Pages)

Local run (put the Firebase web config in `app/web_config.local.json`, git-ignored):

```powershell
cd app
flutter build web --release --dart-define-from-file=web_config.local.json --dart-define=API_URL=http://localhost:8000
cd build/web ; python -m http.server 5000
```

| # | One-time step | Where |
|---|---|---|
| 1 | Enable **Anonymous** sign-in | Firebase → Authentication → Sign-in method |
| 2 | Add a **Web app** (gives the config values) | Firebase → Project settings → Your apps |
| 3 | Add `triphub.vectorlab.me` | Firebase → Authentication → Settings → Authorized domains |
| 4 | Not used: reCAPTCHA / App Check on web (off without a key) | – |
| 5 | Firestore TTL on `expireAt` | commands below |
| 6 | Custom domain `triphub.vectorlab.me` (GitHub Actions creates the Pages project on its first run) | Cloudflare → Workers & Pages → triphub → Custom domains |
| 7 | Secrets `CLOUDFLARE_API_TOKEN` (Pages: Edit), `CLOUDFLARE_ACCOUNT_ID` | GitHub → Settings → Secrets and variables → Actions |
| 8 | Variables `FIREBASE_API_KEY`, `FIREBASE_APP_ID`, `FIREBASE_SENDER_ID`, `FIREBASE_PROJECT_ID`, `FIREBASE_AUTH_DOMAIN` | same page, *Variables* tab |

```powershell
foreach ($c in 'trips','flights','parking','rentals','hotels','spots','idempotency','daily') {
  gcloud firestore fields ttls update expireAt --collection-group=$c --enable-ttl --async --project=triphub-***
}
```

| Demo control | Where |
|---|---|
| Pause the demo | Firestore `config/killSwitch` → `demoEnabled: false` (≤ 5 min) |
| AI caps | 3 per visitor per day, 50 per day in total (env `DEMO_AI_CALLS_PER_USER_PER_DAY`, `DEMO_AI_CALLS_PER_DAY`) |
| New sandboxes | 200 per day (env `DEMO_SEEDS_PER_DAY`) |
| Allowed web origins | env `CORS_ORIGINS` |

---

## 🔒 Security & Data Privacy

* **Strict UID Boundary Isolation**: User data access is checked on every backend operation; cross-user data requests automatically return `404 Not Found`.
* **Zero Direct Client DB Access**: Firestore database security rules lock all client access (`allow read, write: if false;`); data is strictly accessed via the authenticated backend API service account.
* **PII Minimization**: Sensitive document strings (passport numbers, personal identifiers) are filtered before logging and storage.
* **Secret Hygiene**: Private keys, Firebase certificates, and credentials are strictly excluded from version control via `.gitignore` and `.gcloudignore`.
