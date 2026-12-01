# TripHub — Architecture Diagrams & System Design

This document details the complete architectural blueprints, component hierarchies, and data flows of the **TripHub** platform.

---

## 1. High-Level System Architecture

```mermaid
graph TB
    subgraph ClientLayer ["📱 Mobile Client - Flutter"]
        UI["Flutter Presentation Layer<br/>Material 3 / GoRouter"]
        StateMgmt["State Management<br/>Riverpod 2.0 + Notifiers"]
        LocalDB[("Local SQLite Cache<br/>Drift ORM")]
      
        UI <-->|User Actions / UI Rebuilds| StateMgmt
        StateMgmt <-->|Reactive Streams| LocalDB
    end

    subgraph AuthLayer ["🔐 Identity and Auth"]
        FirebaseAuth["Firebase Authentication<br/>Google Sign-In / Email"]
    end

    subgraph BackendLayer ["☁️ Backend Services - GCP Cloud Run"]
        FastAPI["FastAPI Application<br/>Uvicorn ASGI Container"]
        AuthMiddleware["JWT Token Verification and<br/>Security Sanitization"]
        RateLimiter["Rate Limiting and Idempotency<br/>x-op-id tracking"]
      
        FastAPI --> AuthMiddleware
        AuthMiddleware --> RateLimiter
    end

    subgraph StorageLayer ["🗄️ Cloud Storage"]
        Firestore[("Google Cloud Firestore<br/>Native Mode / Server-side only")]
    end

    subgraph AILayer ["🧠 Multimodal Vision AI"]
        VisionLLM["Gemini 2.5 Flash / GPT-4o-mini<br/>Multimodal Ticket Extraction"]
    end

    %% Network Connections
    ClientLayer -->|Firebase ID Bearer Token| FirebaseAuth
    ClientLayer -->|REST API + Bearer Token + Idempotency Key| FastAPI
    RateLimiter -->|CRUD via Service Account| Firestore
    FastAPI -->|Extract Structured Pydantic Schemas| VisionLLM
```

---

## 2. Flutter Frontend Layered Architecture

```mermaid
graph TD
    subgraph Presentation ["🎨 Presentation Layer - UI and State"]
        Widgets["Widgets and Screens<br/>TripDetailsPage, FlightCard, etc."]
        Notifiers["Riverpod AsyncNotifiers<br/>TripListNotifier, FlightFormController"]
        Widgets <-->|ref.watch / ref.read| Notifiers
    end

    subgraph Domain ["📦 Domain Layer - Business Logic and Models"]
        Entities["Freezed Entities<br/>Trip, Flight, Hotel, Rental, Parking, Spot"]
        ValueObjects["TimeTriplet<br/>UTC Timestamp + Local Display + IANA Zone"]
        Entities --- ValueObjects
    end

    subgraph Data ["💾 Data Layer - Repositories and Sources"]
        Repo["Unified TripRepository<br/>keepAlive Provider"]
        LocalSource["Local Drift DataSource<br/>Reactive SQLite DAOs"]
        RemoteSource["Remote REST DataSource<br/>Dio Client + Auth Interceptors"]
      
        Repo --> LocalSource
        Repo --> RemoteSource
    end

    Notifiers -->|Invokes Operations| Repo
    Repo -->|Emits Stream / Maps DTOs| Entities
    LocalSource -->|watchTrips Reactive Stream| Notifiers
```

---

## 3. Offline-First Reactive Data Flow *(target design, Phase 4 — today edits go to the API first, then the cache; viewing works offline)*

```mermaid
sequenceDiagram
    autonumber
    actor User
    participant UI as Flutter UI Widget
    participant State as Riverpod Notifier
    participant Repo as TripRepository
    participant DB as Local Drift SQLite
    participant API as FastAPI Backend
    participant Cloud as Cloud Firestore

    Note over UI,DB: Offline-First Immediate Feedback
    User->>UI: Save / Edit Itinerary Item
    UI->>State: Dispatch addOrUpdateItem
    State->>Repo: Persist Item Typed DTO
    Repo->>DB: Upsert into local SQLite
    DB-->>State: Emit updated reactive Stream
    State-->>UI: Instantly rebuild UI - 0ms perceived latency

    Note over Repo,Cloud: Asynchronous Remote Synchronization
    par Background Sync
        Repo->>API: HTTP POST/PUT /api/v1/trips/{id}/items
        API->>API: Verify Auth and Sanitize Payload
        API->>Cloud: Commit Document Write
        Cloud-->>API: 200 OK
        API-->>Repo: Sync Success
        Repo->>DB: Mark record as Synced
    end
```

---

## 4. Multimodal AI Extraction Pipeline (Human-in-the-Loop)

```mermaid
flowchart TD
    A["📸 User Captures Ticket / Uploads Image"] --> B["📤 Client Sends Image to Backend /api/v1/extract"]
    B --> C["🧹 Backend Sanitizer<br/>PII Redaction and Safety Filtering"]
    C --> D["🧠 Multimodal Vision Model<br/>Gemini 2.5 / GPT-4o-mini"]
    D --> E["📐 Structured JSON Extraction<br/>Pydantic FlightSegmentList Schema"]
  
    E --> F["📱 Flutter Preview Screen<br/>Dual-Flight / Multi-Leg Slider"]
  
    subgraph HumanInTheLoop ["🛡️ Human-In-The-Loop Safety Boundary"]
        F --> G{"Draft State Highlighted<br/>confirmedByUser: false"}
        G -->|User Edits or Approves| H["✅ Save Flights Action"]
        G -->|User Rejects| I["❌ Discard Draft"]
    end
  
    H --> J["💾 Persist to Drift SQLite and Cloud Firestore"]
```

---

## 5. Summary of Architectural Principles

| Principle                       | Implementation Details                                                                                                    |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| **Clean Architecture**    | Strict separation of**Presentation**, **Domain**, and **Data** layers across feature folders.           |
| **State Resilience**      | `@Riverpod(keepAlive: true)` prevents premature disposal during long-running async saves.                               |
| **Type Safety**           | **Freezed** + **Pydantic** JSON schemas enforce strict type validation at both client and server boundaries.  |
| **Zero Direct DB Access** | Cloud Firestore client read/writes are completely locked; all transactions route through authenticated backend endpoints. |
| **Timezone Precision**    | Custom`TimeTriplet` structure preserves true UTC moment, local text formatting, and IANA timezone ID.                   |

---

## 6. Data Sources and Time Zones (Phases 1–2)

```mermaid
graph LR
    App["Flutter app"] -->|GET /airports| API["FastAPI"]
    App -->|GET /weather| API
    App -->|GET /faa/IATA| API
    API -->|cache 1 h| OM["Open-Meteo"]
    API -->|cache 5 min| FAA["FAA NAS feed"]
    API --- AP[("airports.json")]
    App -->|PATCH /trips| API
    API --> FS[("Firestore<br/>trips · cards · checklist")]
    App --- LDB[("Drift SQLite<br/>cache + card_images")]
```

| Endpoint | Purpose | States |
|---|---|---|
| `GET /api/v1/airports?codes=` | IATA → name, lat/lng, IANA zone | unknown codes omitted |
| `GET /api/v1/weather?iata=&at=` | hourly forecast within 7 days | 404 unknown airport · 422 out of range · 503 disabled/unavailable |
| `GET /api/v1/faa/{iata}` | airport-level delays and closures | `normal` · `events` · `unavailable` (not covered / upstream error / stale) |

```mermaid
flowchart LR
    T["TripZones<br/>(per trip)"] --> F["Flights → airport zone"]
    T --> P["Parking → outbound departure airport"]
    T --> D["Rental · Hotel → outbound arrival airport"]
    T --> V["Everything else → device zone"]
```

| Local-only data | Where | Note |
|---|---|---|
| Server-synced cache | Drift tables (dropped and refilled on schema change) | read cache |
| `card_images` | Drift table, never dropped by migrations | photo paths are device-specific |
| Settings (°F/°C) | `shared_preferences` | not synced |

