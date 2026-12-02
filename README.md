# TripHub ✈️

**Every detail of a flight trip in one place.** Snap a ticket, get a timeline, never miss a deadline.

### ▶️ [Try it live: triphub.vectorlab.me](https://triphub.vectorlab.me) (no sign-up) · [60 s video](https://triphub.vectorlab.me/demo.mp4)

| One tap to a live demo | Timeline, weather, FAA | AI scan of a sample ticket |
|:---:|:---:|:---:|
| <img src="docs/images/next-up.gif" width="240"> | <img src="docs/images/live-data.gif" width="240"> | <img src="docs/images/scan.gif" width="240"> |

<details><summary>Screenshots</summary>

| Trip page | Reminders + checklist | Timeline + live data | AI ticket scan |
|:---:|:---:|:---:|:---:|
| <img src="docs/images/overview.png" width="200"> | <img src="docs/images/reminders-checklist.png" width="200"> | <img src="docs/images/timeline.png" width="200"> | <img src="docs/images/ai-scan.png" width="200"> |
| Dates, route, Next up | Planned times, colored notes | Weather · FAA status · local times | Fields fill in, you confirm |

</details>

---

## Features

| | Feature | What you get | Data source | Status |
|---|---|---|---|:---:|
| 🤖 | **AI ticket scan** | Photo or screenshot → flights filled in; every field is reviewed before saving | Gemini / GPT-4o-mini via FastAPI | ✅ |
| 🕒 | **Timeline** | Items in time order, grouped by *local* day (Today / Tomorrow) | on-device | ✅ |
| ⏭️ | **Next up** | The next deadline with a live countdown (check-in, bag drop, pickup…) | on-device | ✅ |
| 🔔 | **Reminders** | Local notifications, only for times you confirmed | on-device | ✅ |
| 🌦️ | **Weather** | Departure + arrival forecast within 7 days, °F / °C | Open-Meteo | ✅ |
| 🛫 | **Airport status** | FAA delays and closures — a failed lookup is *never* shown as "normal" | FAA NAS feed | ✅ |
| 🗺️ | **Route map** | Airports and legs on a bundled map, no map API | Natural Earth | ✅ |
| 🅿️ | **Parking pin** | On return day: spot, note and photo of where you parked | device photos | ✅ |
| ✅ | **Checklist** | Red / amber / teal notes: tick, recolor, add, delete | Firestore | ✅ |
| 📍 | **Place buttons** | Navigate · Uber · Lyft · Call | deep links | ✅ |
| 📴 | **Offline editing** | Edit without a connection, sync later | — | ⏳ later (Phase 4) |
| 🌐 | **Public web demo** | A private sample trip per visitor, gone after 7 days | Anonymous auth + Firestore TTL | ✅ |
| 🏪 | **Play Store** | Closed test → release | — | ⏳ later (Phase 5) |

---

## Architecture

```mermaid
graph LR
    App["📱 Flutter app<br/>Riverpod · Drift cache"]
    API["⚡ FastAPI<br/>Cloud Run"]
    DB[("🔥 Firestore<br/>server-side only")]
    Auth["🔐 Firebase Auth"]
    AI["🧠 Gemini / GPT-4o-mini"]
    Wx["🌦️ Open-Meteo"]
    FAA["🛫 FAA NAS status"]
    Air[("📚 airports.json<br/>IATA → location + time zone")]

    App -->|ID token| Auth
    App -->|REST + token| API
    API --> DB
    API --> AI
    API --> Wx
    API --> FAA
    API --- Air
```

## AI scan flow

```mermaid
flowchart LR
    A["📸 Photo"] --> B["Compress<br/>1600 px"] --> C["Upload<br/>(memory only)"] --> D["Extract<br/>no PII"] --> E["Review screen<br/>fields highlighted"]
    E -->|confirm| F["💾 Save<br/>airport-local time + zone"]
    E -->|cancel| G["Nothing stored"]
```

## Web demo sandbox

```mermaid
sequenceDiagram
    actor V as Visitor
    participant W as Web app (Cloudflare Pages)
    participant A as Firebase Auth
    participant B as FastAPI (Cloud Run)
    participant F as Firestore
    V->>W: Try demo
    W->>A: anonymous sign-in
    A-->>W: private uid
    W->>B: POST /demo/start
    B->>F: create sample trip, departing tomorrow (expireAt = +7 days)
    W->>B: use the app normally
    F-->>F: TTL deletes expired data
```

## Trip page

```mermaid
flowchart TD
    H["Trip header<br/>dates + route from the itinerary"] --> N["Next up banner"]
    N --> P["Parking pin<br/><i>return day only</i>"]
    P --> R["Reminders"]
    R --> C["Checklist"]
    C --> M["Route map"]
    M --> T["Timeline<br/>day · No date yet · Ideas · Past"]
```

## Time handling

| Stored per time | Meaning |
|---|---|
| `utcInstant` | the exact moment |
| `ianaTimeZone` | the place's zone (airport, or the destination for hotel/rental) |
| `rawLocalText` | what was typed or scanned |
| `confirmedByUser` | reminders fire only when `true` |

Times are always **shown and typed in the place's own zone** (`2026-09-04 17:43`, `5:43 PM EDT`), never the phone's.

---

## Stack

| Layer | Tech |
|---|---|
| App | Flutter · Riverpod · Drift (SQLite) · GoRouter · Freezed |
| Backend | FastAPI · Pydantic v2 · httpx |
| Data | Firestore (master) · on-device SQLite (cache + photo links) |
| Auth | Firebase Auth (Google, anonymous demo) |
| Hosting | Google Cloud Run (scale to zero) · Cloudflare Pages (web) |
| CI/CD | GitHub Actions: web and backend deploy separately, keyless to Google Cloud |

## Cost & safety

| Control | Setting |
|---|---|
| Cloud Run | `max-instances=2`, `min-instances=0` |
| AI calls | 200 per day in total · 20 per user per day · 5 per minute · 5 MB upload cap |
| Public demo | 3 AI scans per visitor and 50 in total per day · 200 new sandboxes per day · `demoEnabled` switch |
| Kill switch | `config/killSwitch` turns off AI / weather / FAA instantly |
| Abuse | Firebase App Check (monitor mode) · per-user rate limits |
| Privacy | PII fields never extracted · logs carry no trip data · photos stay on the device |
| External data | free sources only (Open-Meteo, FAA, Natural Earth) |

## Run it

```powershell
cd backend ; python -m venv venv ; .\venv\Scripts\pip install -e ".[dev]"
.\venv\Scripts\uvicorn app.main:app --reload --port 8000
cd ..\app ; flutter pub get ; dart run build_runner build
flutter run --dart-define=API_URL=http://10.0.2.2:8000
```

Full setup (Firebase, env vars, deploy): [docs/SETUP.md](docs/SETUP.md)

## Docs

| | |
|---|---|
| [docs/PROGRESS.md](docs/PROGRESS.md) | phase tracker and known gaps |
| [ARCHITECTURE.md](ARCHITECTURE.md) | system diagrams |
| [UI_STRUCTURE.md](UI_STRUCTURE.md) | screens and navigation |
| [docs/superpowers/specs/](docs/superpowers/specs/) | showcase design, Dusk theme design |
| [docs/demo/src/](docs/demo/src/) | scripts that record the README screenshots, GIFs (`media.py`) and the 60 s video (`record.py` + `compose.py`) from the live demo |
