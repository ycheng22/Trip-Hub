> **Status:** this file is the original Sprint 1–5 plan. Current progress lives in [docs/PROGRESS.md](docs/PROGRESS.md).

# TripHub — Sprint 1 Plan

## Quick Reference: Manual Steps → Blocked Coding Tasks

| Manual Step | Description | Blocks Tasks |
|---|---|---|
| M1 | Create Firebase project & register Android app | T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13 |
| M2 | Enable Auth providers (Google + Email/Password) | T5, T11, T12 |
| M3 | Obtain & register SHA-1/SHA-256 fingerprints | T11, T12 (Google Sign-In on device) |
| M4 | Create Firestore database (Native mode) | T6, T7, T8, T9, T10, T13 |
| M5 | Lock Firestore security rules (`allow read, write: if false`) | T6 (validation) |
| M6 | Enable GCP APIs (Cloud Run, Artifact Registry, etc.) | T14 (deployment only) |
| M7 | Create backend service account & configure ADC | T6, T7, T8, T9, T10, T13 |
| M8 | Set backend `.env` file with real values | T6, T7, T8, T9, T10, T13 |
| M9 | Local FastAPI smoke-test with real token | T10 (E2E validation) |
| M10 | Docker build & deploy to Cloud Run | T14 |
| M11 | Back-fill Cloud Run URL into Flutter config | T13 (device E2E) |
| M12 | Set GCP budget alert ($5/month) | — (no blocker, but do early) |
| M13 | Verify Android config (minSdk, package, permissions) | T11, T12 |

> **Recommended order for manual steps:** M1 → M2 → M3 → M13 → M4 → M5 → M6 → M7 → M8 → M12 → M9 → M10 → M11

---

## Task List

### T0 — Project scaffolding & config files [AGENT]
**Goal:** Create monorepo skeleton, `.gitignore`, `README.md`, format/lint configs, and all empty directory/file stubs.
**Files:**
- `README.md`, `.gitignore`, `.cursor/rules/triphub.mdc` (already created)
- `backend/pyproject.toml`, `backend/Dockerfile`, `backend/.env.example`, `backend/ruff.toml`
- `app/pubspec.yaml`, `app/analysis_options.yaml`
- All `__init__.py` and stub Dart files per the required structure
**Completion criteria:** `git ls-files` shows the full tree; `cd backend && pip install -e ".[dev]"` succeeds; `cd app && flutter pub get` succeeds.
**Estimated time:** 30 min

---

### T1 — Backend core infrastructure [AGENT]
**Goal:** Implement backend core modules: config, logging (sanitised), error handling, security (Firebase ID Token verification), and request middleware (requestId, timing).
**Files:**
- `backend/app/main.py`
- `backend/app/core/config.py`
- `backend/app/core/security.py` — Firebase ID Token verification using `google-auth` + Google public keys
- `backend/app/core/logging.py` — structured JSON logger; sanitisation enforced
- `backend/app/core/errors.py` — unified error response model
- `backend/app/api/v1/deps.py` — `get_current_user` dependency
**Completion criteria:** App starts (`uvicorn app.main:app`); unauthenticated request returns 401; logs contain only allowed fields.
**Estimated time:** 45 min
**BLOCKED-BY:** M7, M8 (needs real GCP project ID for token verification issuer check; needs `.env`)

---

### T2 — Backend data models & schemas [AGENT]
**Goal:** Define Pydantic v2 models for the Trip entity, time triplet, field-level source, system fields, and all request/response schemas.
**Files:**
- `backend/app/models/enums.py` — `CardType`, `FieldSource`, etc.
- `backend/app/models/common.py` — `TimeTriplet`, `SourcedField`, system field mixin
- `backend/app/models/trip.py` — `TripDocument` (Firestore document model)
- `backend/app/schemas/base.py` — `ApiResponse`, `ErrorResponse`, `PaginatedResponse`
- `backend/app/schemas/trip.py` — `TripCreate`, `TripUpdate`, `TripResponse`
**Completion criteria:** All models importable; `TripCreate` example validates correctly; system fields are non-nullable.
**Estimated time:** 40 min

---

### T3 — Health endpoint [AGENT]
**Goal:** `GET /healthz` returns `{"status": "ok"}` — no auth required.
**Files:**
- `backend/app/api/v1/routes_health.py`
- Wire into `main.py`
**Completion criteria:** `curl localhost:8000/healthz` → 200.
**Estimated time:** 5 min

---

### T4 — Firestore client & repositories [AGENT]
**Goal:** Implement Firestore client wrapper, trip repository (CRUD + soft delete), and idempotency repository.
**Files:**
- `backend/app/repositories/firestore_client.py` — initialises `google.cloud.firestore` client
- `backend/app/repositories/trip_repository.py` — `create`, `get`, `update`, `list_by_user`, `soft_delete`
- `backend/app/repositories/idempotency_repository.py` — `check_and_set(opId)`
**Completion criteria:** Unit-testable with mocked Firestore client; all CRUD paths covered.
**Estimated time:** 50 min
**BLOCKED-BY:** M4, M7, M8 (needs Firestore DB and service account for integration tests)

---

### T5 — Trip service layer [AGENT]
**Goal:** Business logic: create trip, get trip, list trips (with `updatedSince` filter), update trip, soft-delete. Enforces uid isolation (404 on cross-user access). Idempotency check on writes.
**Files:**
- `backend/app/services/trip_service.py`
**Completion criteria:** Unit tests pass with mocked repository.
**Estimated time:** 35 min

---

### T6 — Trip API routes [AGENT]
**Goal:** Wire all six endpoints into FastAPI router with Pydantic validation.
**Files:**
- `backend/app/api/v1/routes_trips.py`
  - `GET /api/v1/trips?updatedSince=`
  - `POST /api/v1/trips`
  - `GET /api/v1/trips/{tripId}`
  - `PATCH /api/v1/trips/{tripId}`
  - `POST /api/v1/trips/{tripId}/delete`
**Completion criteria:** All routes registered; OpenAPI docs show correct request/response models.
**Estimated time:** 30 min
**BLOCKED-BY:** M4, M7, M8 (needs live Firestore for true integration test)

---

### T7 — Backend unit tests: security [AGENT]
**Goal:** Test token verification — valid token, expired token, wrong audience, malformed token.
**Files:**
- `backend/tests/test_security.py`
**Completion criteria:** `pytest backend/tests/test_security.py` passes (≥ 4 test cases).
**Estimated time:** 25 min

---

### T8 — Backend unit tests: trip service [AGENT]
**Goal:** Test trip service — create, get, list, update, soft-delete, cross-user 404, idempotency dedup.
**Files:**
- `backend/tests/test_trip_service.py`
**Completion criteria:** `pytest backend/tests/test_trip_service.py` passes (≥ 5 test cases).
**Estimated time:** 30 min

---

### M1–M8 — Firebase / GCP manual setup [MANUAL]
**Goal:** Complete all Firebase & GCP configuration.
**Details:** See `SETUP_MANUAL.md` for step-by-step instructions.
**Completion criteria:** `SETUP_MANUAL.md` checklist all green.

---

### T9 — Backend integration smoke test [AGENT]
**Goal:** Write a short integration test script that hits the live local FastAPI with a real Firebase ID Token.
**Files:**
- `backend/tests/integration/test_smoke.py` (or a helper script)
**Completion criteria:** Create + read + update + soft-delete round-trip succeeds.
**Estimated time:** 20 min
**BLOCKED-BY:** M1, M2, M4, M7, M8, M9

---

### T10 — Flutter project initialisation & core [AGENT]
**Goal:** Create Flutter app, configure dependencies, theme, router, env config, API client (with ID Token injection), result/failure types, time triplet utilities.
**Files:**
- `app/pubspec.yaml` — dependencies (riverpod, go_router, drift, firebase_core, firebase_auth, google_sign_in, dio, freezed, json_serializable, etc.)
- `app/lib/main.dart`
- `app/lib/app.dart` — router + theme
- `app/lib/core/env.dart`
- `app/lib/core/api_client.dart` — Dio with auth interceptor
- `app/lib/core/result.dart`, `app/lib/core/failure.dart`
- `app/lib/core/time/` — time triplet model & formatting
**Completion criteria:** `flutter pub get` succeeds; app launches to a placeholder screen.
**Estimated time:** 45 min
**BLOCKED-BY:** M1 (needs `google-services.json`)

---

### T11 — Flutter auth feature [AGENT]
**Goal:** Login screen (Google + Email/Password), logout, auth state persistence via Firebase, auth provider with Riverpod.
**Files:**
- `app/lib/features/auth/presentation/login_page.dart`
- `app/lib/features/auth/providers/auth_provider.dart`
- Router guard: redirect to login if not authenticated
**Completion criteria:** Google Sign-In + Email/Password login work on emulator/device; token is passed to API client.
**Estimated time:** 50 min
**BLOCKED-BY:** M1, M2, M3, M13

---

### T12 — Flutter domain & data layer for Trips [AGENT]
**Goal:** Trip entity, DTOs, remote API service, repository implementation, Drift local database (tables, DAOs).
**Files:**
- `app/lib/domain/entities/trip.dart`, `app/lib/domain/entities/time_triplet.dart`
- `app/lib/domain/repositories/trip_repository.dart` (abstract)
- `app/lib/data/remote/dto/trip_dto.dart`
- `app/lib/data/remote/trip_api.dart`
- `app/lib/data/local/database.dart`, `app/lib/data/local/tables.dart`, `app/lib/data/local/daos/trip_dao.dart`
- `app/lib/data/repositories/trip_repository_impl.dart` — reads from cache (Drift), writes to API then updates cache
**Completion criteria:** `flutter pub run build_runner build` succeeds; Drift DB generates without errors.
**Estimated time:** 60 min

---

### T13 — Flutter trip screens (list + create/edit + delete) [AGENT]
**Goal:** Trip list page (sorted by departure ascending; past trips collapsed under "History"), create/edit page (draft object pattern), soft-delete with confirmation dialog. Riverpod providers for list & draft state.
**Files:**
- `app/lib/features/trips/presentation/trip_list_page.dart`
- `app/lib/features/trips/presentation/trip_edit_page.dart`
- `app/lib/features/trips/presentation/widgets/` — trip card, history section
- `app/lib/features/trips/providers/trip_list_provider.dart`
- `app/lib/features/trips/providers/trip_draft_provider.dart`
**Completion criteria:** Full create → list → edit → delete flow works on device against live API.
**Estimated time:** 70 min
**BLOCKED-BY:** M11 (needs Cloud Run URL or local backend URL configured)

---

### T14 — Flutter widget test [AGENT]
**Goal:** At least one widget test for the trip list or login page.
**Files:**
- `app/test/features/trips/trip_list_page_test.dart` (or similar)
**Completion criteria:** `flutter test` passes.
**Estimated time:** 20 min

---

### M10–M13 — Deploy & device verification [MANUAL]
**Goal:** Docker build, Cloud Run deploy, back-fill URL, device test.
**Details:** See `SETUP_MANUAL.md`.

---

### T15 — Final E2E verification & README update [AGENT]
**Goal:** Update README with architecture overview, local dev instructions, and Sprint 1 completion checklist.
**Files:**
- `README.md`
**Completion criteria:** All 5 Sprint 1 acceptance criteria documented and verifiable.
**Estimated time:** 15 min

---

## Sprint 1 Acceptance Criteria (recap)

1. ✅ Debug APK installed on real device; Google login succeeds; logout + re-login works
2. ✅ Create trip → kill app → reopen → trip still there; edit + save works; soft-delete hides from list but `isDeleted=true` in Firestore
3. ✅ Same account on different device sees the same trips
4. ✅ List sorted by departure time ascending; past trips collapsed at bottom
5. ✅ Backend logs contain zero business field values

---

## Out-of-Scope (deferred to future sprints)

- AI image recognition, photo upload, Gemini/OpenAI
- Offline writes, outbox sync, retry
- Weather, FAA, maps, notifications, share
- Parking / car rental / hotel / attraction cards
- PIN / biometrics / account deletion / Play Store config
 
 # #   S p r i n t   2   P l a n  
 C o n t a i n s   t a s k s   S 2 - 1   t h r o u g h   S 2 - 1 0   f o r   a d d i n g   6   c a r d   t y p e s .  
 
# Sprint 4 Plan (AI Flight Extraction)

> **Context:** Sprint 1 and Sprint 2 are accepted. We skipped Sprint 3 (Offline Sync) for Demo priorities.

### S4-1 � Manual Configuration: API Keys & Secrets [MANUAL]
**Goal:** Apply for model API Keys, store in Secret Manager, inject locally.
**Files:** SETUP_MANUAL.md, ackend/.env.example, ackend/.env
**Criteria:** Backend can read AI_MODEL and the API Key from environment variables.
**Estimated Time:** 20 min

### S4-1b � Airport & Timezone Mapping [AGENT]
**Goal:** Generate offline airport-to-timezone data table.
**Files:** ackend/scripts/build_airports.py, ackend/app/data/airports.json, ackend/app/services/airport_service.py, ackend/app/services/time_resolver.py, ackend/tests/test_time_resolver.py
**Criteria:** Generate <2MB json, offline timezone resolution passes all tests, no fallback to UTC/device timezone.
**Estimated Time:** 90 min

### S4-2 � Backend Extraction Service [AGENT]
**Goal:** Implement model client, Pydantic schema, prompts, PII defense, and timeout handling.
**Files:** ackend/app/core/config.py, ackend/app/services/ai/model_client.py, ackend/app/services/ai/prompts.py, ackend/app/schemas/extraction.py, ackend/app/services/ai/pii_scanner.py, ackend/app/api/v1/routes_extract.py, ackend/tests/test_extraction.py
**Criteria:** Return structured JSON on valid image, empty PII fields, handle timeouts.
**Estimated Time:** 120 min

### S4-3 � PII Defense Verification [AGENT]
**Goal:** Verify all 3 layers of PII defense.
**Files:** ackend/tests/test_pii_defense.py
**Criteria:** PII fields are removed, logs show counts but no content.
**Estimated Time:** 30 min

### S4-4 � Client Upload Pipeline [AGENT]
**Goal:** Implement photo/gallery picking, compression, local storage, and multipart upload.
**Files:** pp/pubspec.yaml, image_compress_service.dart, image_storage_service.dart, card_api.dart, extraction_provider.dart, light_form.dart
**Criteria:** Successfully initiate and complete image upload from device.
**Estimated Time:** 90 min

### S4-5 � Preview Confirmation Page [AGENT]
**Goal:** Implement UI to review AI extracted fields before saving to DB.
**Files:** light_preview_page.dart, light_preview_state.dart
**Criteria:** Yellow highlights for AI fields, edits change state to USER, requires explicit save.
**Estimated Time:** 120 min

### S4-6 � Original Image Tab & Fallback [AGENT]
**Goal:** Dual tabs for flight card and fallback to manual entry on AI failure.
**Files:** light_form.dart, light_image_store.dart, extraction_provider.dart
**Criteria:** Irrelevant image triggers fallback edit page; missing image shows placeholder.
**Estimated Time:** 60 min

### S4-7 � Model Comparison [AGENT + MANUAL]
**Goal:** Compare Gemini and OpenAI on 10-20 screenshots.
**Files:** ackend/scripts/model_comparison.py, PLAN.md
**Criteria:** Document comparison results and select default model.
**Estimated Time:** 4 hours

## Sprint 4.5: UI Theme Refactoring (Aviation Navy)

### S4.5-1 - Core Theme Definitions [AGENT]
**Goal:** Create global theme tokens, fonts, semantic colors, and provider without touching business widgets.
**Files:** lib/core/theme/app_colors.dart, lib/core/theme/app_theme.dart, lib/core/theme/app_typography.dart, lib/core/theme/app_spacing.dart, lib/core/theme/semantic_colors.dart, lib/core/theme/theme_provider.dart, lib/app.dart, pubspec.yaml
**Criteria:** All theme files exist, Inter/Noto Sans SC configured correctly with fallback, Riverpod provider exposes theme. Changing pp_colors.dart's primary color propagates globally.
**Estimated Time:** 45 min
**Estimated Lines Changed:** +300 lines

### S4.5-2 - Theme Migration: Auth & Shared Widgets [AGENT]
**Goal:** Replace hardcoded colors, sizes, and spacing in auth screens and shared UI components with Theme/AppSpacing/AppRadius constants.
**Files:** lib/features/auth/**/*, lib/shared/widgets/**/*
**Criteria:** No Color(0x or Colors. remains in these folders. Visual regressions are checked via emulator.
**Estimated Time:** 60 min
**Estimated Lines Changed:** ~200 lines

### S4.5-3 - Theme Migration: Trip List [AGENT]
**Goal:** Refactor the Home Trip List to the Aviation Navy style.
**Files:** lib/features/trips/presentation/list/**/*
**Criteria:** Trip cards show primary color for countdowns, proper elevation, correct titleMedium/bodyLarge text hierarchies. Expired trips use onSurfaceVariant.
**Estimated Time:** 60 min
**Estimated Lines Changed:** ~150 lines

### S4.5-4 - Theme Migration: Trip Detail & Edit [AGENT]
**Goal:** Refactor the Trip Detail timeline, 6 types of cards, and Edit Trip views.
**Files:** lib/features/trips/presentation/detail/**/*, lib/features/trips/presentation/edit/**/*, lib/features/trips/presentation/cards/**/*
**Criteria:** Cards use surface background, radius 16, elevation 1. Labels use bodySmall + onSurfaceVariant, values use bodyLarge + onSurface. No Colors. hardcoding remains.
**Estimated Time:** 120 min
**Estimated Lines Changed:** ~400 lines

### S4.5-5 - Theme Migration: AI Preview & Semantic Colors [AGENT]
**Goal:** Apply TripHub semantic colors (pendingConfirm, offlineBanner, dataUnavailable, etc.) to the AI Flight Extraction Preview page and status indicators.
**Files:** lib/features/trips/presentation/cards/flight_form.dart
**Criteria:** Preview page uses pendingConfirm for pending fields (no hardcoded yellow). 	imeUnconfirmed uses warning icon/text. deadlineCritical uses red text/icon + errorContainer background.
**Estimated Time:** 60 min
**Estimated Lines Changed:** ~150 lines


## Sprint 5 Plan (Notifications & External Data)

> **Context:** Sprints 1, 2, 4, and 4.5 are completed. We follow a Demo-first strategy and skipped Sprint 3 (Offline Sync). Architecture is currently online-first. This sprint introduces local notifications, weather, FAA status, and static maps. **Strict adherence to Aviation Navy theme tokens is mandatory.**

### S5-1 - Notification Engine [AGENT]
**Goal:** Compute the trigger time for 6 types of reminders based on `utcInstant` and IANA timezone.
**Files:** `app/lib/features/trips/services/notification_calculator.dart`, `app/test/features/trips/notification_calculator_test.dart`
**Criteria:** Pure functions computing reminder times pass all unit tests (cross-timezone & DST cases handled correctly).
**Estimated Time:** 60 min
**Depends on:** S4-1b (time_resolver / airports)

### S5-2 - Notification Scheduling [AGENT]
**Goal:** Integrate `flutter_local_notifications`, request Android permissions, and handle schedule/cancel/reschedule logic.
**Files:** `app/pubspec.yaml`, `app/lib/features/trips/services/notification_service.dart`, `app/lib/features/trips/providers/notification_provider.dart`
**Criteria:** Check-in and baggage reminders fire on a real device. Missing timezones or unconfirmed times skip scheduling and display "Time unconfirmed, reminder not set".
**Estimated Time:** 90 min

### S5-3 - Reminder UI & Theme Constraints [AGENT]
**Goal:** Implement reminder area in detail page, red baggage tag, and pending unconfirmed time hints using strict semantic colors.
**Files:** `app/lib/features/trips/presentation/detail/trip_detail_page.dart`, `app/lib/features/trips/presentation/cards/flight_card.dart`
**Criteria:** Four states correctly rendered (active, expired, unconfirmed, missing permission). Bag drop tag uses `deadlineCritical` (errorContainer background + error text). Unconfirmed time uses `timeUnconfirmed` (warning icon/text, no background).
**Estimated Time:** 90 min

### S5-4 - Weather Card [AGENT]
**Goal:** Backend Open-Meteo integration with 1-hour cache, client UI for weather within 7 days. Feature flagged.
**Files:** `backend/app/services/weather_service.py`, `backend/app/api/v1/routes_weather.py`, `app/lib/features/trips/presentation/cards/weather_card.dart`
**Criteria:** Appears only if departure is <= 7 days. Failed load silently hides or shows neutral text (`dataUnavailable` color). Follows standard card styling (surface background, radius 16, elevation 1).
**Estimated Time:** 90 min
**Depends on:** S4-1b (airport table)

### S5-5 - FAA Airport Status [AGENT]
**Goal:** Fetch NAS airport events, cache 3-5 minutes, distinct UI states for success vs failure. Feature flagged.
**Files:** `backend/app/services/faa_service.py`, `backend/app/api/v1/routes_faa.py`, `app/lib/features/trips/presentation/cards/faa_status_card.dart`
**Criteria:** Strict semantic colors: normal status uses `statusNormal` (green). Timeouts/failures return explicit unavailable state and use `dataUnavailable` (grey). Clear disclaimer: "Airport-level status, does not represent specific flight".
**Estimated Time:** 90 min
**Depends on:** S4-1b (airport table)

### S5-6 - Static Map & External App Deep Links [AGENT]
**Goal:** Place airport coordinates on built-in US map illustration, provide Uber/Lyft/Map/Phone quick actions. Feature flagged.
**Files:** `app/lib/features/trips/presentation/widgets/static_map_widget.dart`, `app/pubspec.yaml`
**Criteria:** Map uses theme colors (`surfaceVariant` land, `outline` borders, `primary` markers). Deep links degrade gracefully (copy to clipboard) if apps are not installed.
**Estimated Time:** 90 min
