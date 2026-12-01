# Phase 3: Public Web Demo Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans (owner chose **Native**) to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Anyone can open `https://triphub.vectorlab.me`, tap **Try demo (no sign-up)** and use a private, pre-filled TripHub sandbox with live data.

**Architecture:** The existing Flutter app gains a web target; platform differences sit behind four small seams (database, image store, notifications, Firebase options). Visitors sign in with Firebase Anonymous Auth; `POST /api/v1/demo/start` atomically seeds a date-shifted trip for that uid. Everything a demo uid writes carries `expireAt` and is removed by Firestore TTL.

**Tech Stack:** Flutter 3.44.4 web (JS/CanvasKit), drift 2.34 + `drift_flutter`, `firebase_app_check`, FastAPI, Firestore, Cloudflare Pages, GitHub Actions.

**Spec:** [2026-11-24-triphub-showcase-design.md](../specs/2026-11-24-triphub-showcase-design.md) §5 Phase 3, §6, §7

## Global Constraints

- No automated tests (owner rule): verify with `flutter analyze lib`, Chrome via Playwright, `curl`, and an Android smoke run. Skip TDD steps.
- All writes go through FastAPI; Firestore client access stays locked.
- Never show made-up data as real; a failed source shows "unavailable".
- Cost: Cloud Run `max-instances=2`, `min-instances=0`; free tiers only. Demo AI limits: **3/day per uid and 50/day globally**.
- Over-limit copy, exact: `Demo AI limit reached today, try the manual form.`
- Login button copy, exact: `Try demo (no sign-up)`; primary on web, secondary on Android.
- Web reminders copy, exact: `Reminders are sent on the Android app.`
- Demo docs: `expireAt = now + 7d`, stored as a native Firestore Timestamp (TTL ignores ISO strings).
- Demo content is fictional: no real confirmation codes or names; outbound departure is **tomorrow** (owner choice, so FAA status shows).
- Android must not regress: `triphub.sqlite` stays at the same path (it holds the only copy of `card_images`).
- The owner's own trips must not be touched.
- Ask the owner before: deploying Cloud Run, changing Firebase/GCP settings, creating Cloudflare resources, pushing.
- Docs: diagrams and tables, minimal prose.

## Decisions that differ from or extend the spec

| Spec / assumption | Found | Decision |
|---|---|---|
| Web pings `/healthz` | Cloud Run answers `/healthz` with Google's own 404 page; `/health` works | Use `/health` |
| Drift wasm | Best mode (OPFS) needs COOP/COEP headers, which break Google's sign-in popup | Do not set COOP/COEP; Drift falls back to IndexedDB |
| – | Failed AI calls still cost money, but today's quota is refunded on failure | Demo quota is **never** refunded |
| – | Anyone can mint anonymous uids in a loop | Cap **200 demo seeds/day** globally + `demoEnabled` kill switch |
| – | Refreshing `/trips/:id` in a browser loses the in-memory trip | Load the trip by id from the local DB |
| – | Layout is phone-only | On wide screens, centre the app at 560 px |
| – | Sample tickets with fixed dates would go stale | Draw them at runtime with dates after today |
| README "Try it live" | GitHub repo is **private** | Will be public (owner); scan the git history for secrets first |
| Departure = today + 3 | FAA status only shows ±1 day of departure, so it is hidden on the demo's first view | **Today + 1** (owner approved) |

## Review Focus

| # | Condition | Expected |
|---|---|---|
| 1 | Two tabs, or a double tap, call `/demo/start` at once | Exactly one demo trip, both calls succeed (Task 2) |
| 2 | Error replies (401/429/503) reach the browser | They carry CORS headers, so the app shows the real message, not "network error" (Task 1) |
| 3 | Backend cold or `/health` rate limited (429) | Any HTTP reply counts as awake; a failed ping never blocks login (Task 6) |
| 4 | Browser refresh on a trip page; returning visitor whose data expired | Trip reloads; expired sandbox is reseeded, not an empty list (Tasks 5, 6) |
| 5 | Upgrading an existing Android install | Photos and cached trips survive the Drift opener change (Task 3) |

---

### Task 1: Backend web access (CORS) and demo identity

**Files:** Modify `backend/app/main.py`, `core/config.py`, `api/middlewares.py`, `api/v1/deps.py`. Create `backend/app/core/demo.py`.

**Interfaces – Produces:**
- `demo.is_demo_ctx: ContextVar[bool]` (default False); `demo.is_demo() -> bool`; `demo.expiry_fields() -> dict` → `{"expireAt": <aware UTC datetime, now+7d>}` when demo, else `{}`
- `request.state.is_demo: bool`; dependency `require_demo_uid(request) -> str` (403 `DEMO_ONLY` otherwise)
- `settings.cors_origins: str = "https://triphub.vectorlab.me"` (comma separated)

- [ ] **Step 1:** Add `CORSMiddleware` **last** (outermost): listed origins plus `allow_origin_regex=r"http://localhost:\d+"`; methods `GET, POST, PATCH, OPTIONS`; headers `Authorization, Content-Type, X-Op-Id, X-Firebase-AppCheck`; `expose_headers=["Retry-After"]`; no credentials (auth is a bearer token).
- [ ] **Step 2:** In the JWT middleware, set `is_demo` from `decoded["firebase"]["sign_in_provider"] == "anonymous"` on `request.state` and `is_demo_ctx` (reset to False for every request, set before `call_next`).
- [ ] **Step 3: Verify.** `curl -si -X OPTIONS localhost:8000/api/v1/trips -H "Origin: http://localhost:5000" -H "Access-Control-Request-Method: GET"` → 200 with `access-control-allow-origin`. Same origin, GET without a token → **401 with** that header. `Origin: https://evil.example` → header absent.
- [ ] **Step 4:** Commit `feat(backend): CORS for the web app and demo identity`.

### Task 2: Demo seeding, expiry and AI caps

**Files:** Create `backend/app/services/demo_service.py`, `services/demo_trip.py`, `api/v1/routes_demo.py`. Modify the six trip/card repositories' `create`, `idempotency_repository.py`, `quota_service.py`, `routes_extract.py`, `config_service.py`, `main.py`.

**Interfaces**
- Consumes: Task 1.
- Produces: `POST /api/v1/demo/start` → `{"data": {"tripId": str, "created": bool}}`; `build_demo_trip(uid: str, today: date) -> DemoTrip` with `.trip`, `.cards: list[tuple[str, document]]` (subcollection name, document); `config_service.is_demo_enabled`

- [ ] **Step 1:** `create` in every trip/card repository merges `demo.expiry_fields()` **after** `model_dump(mode="json")`, so the value stays a datetime. Same for `idempotency` and `usage/*/daily/*` documents.
- [ ] **Step 2:** `build_demo_trip`. Trip id = `str(uuid5(NAMESPACE_URL, "triphub-demo:" + uid))`; card ids are uuid5 of trip id + slot name. `today` is the date in `America/New_York`; D = today+1. All times `confirmedByUser=True`, built with `zoneinfo` in the place's own zone.

| Card | Content |
|---|---|
| Trip | "San Francisco long weekend"; checklist of 6 items, 2 done, mixed colors |
| Parking | CLT Long Term 2, spot "C-14", landmark note, D 05:30 → D+3 22:00, shuttle every 10 min |
| Flight out | "Blue Ridge Air" 1842, CLT→SFO, D 07:45→10:20, terminal/gate/seat set, checked bag, confirmation `DEMO01` |
| Flight back | "Blue Ridge Air" 1867, SFO→CLT, D+3 13:10→21:05 |
| Rental | Hertz SFO, D 11:15 → D+3 10:45, confirmation `DEMO02` |
| Hotels | Two fictional names with SF addresses: D 15:00→D+1 11:00; D+1 15:00→D+3 11:00 |
| Spots | Golden Gate Bridge (SIGHT), Ferry Building (FOOD), Union Square (SHOPPING) |

Phones use the `555-01xx` range. Passenger names stay empty.

- [ ] **Step 3:** `DemoService.start(uid)`, with the route using `require_demo_uid` so a real account is never seeded:
  1. `demoEnabled` false → 503 `DEMO_DISABLED`, "The demo is paused right now."
  2. Trip doc exists (deleted or not) → `created=False`, no writes.
  3. Transactionally increment `usage/_demo/daily/{yyyymmdd}.seeds`; at 200 → 429 `DEMO_BUSY`, "The demo is busy today. Please try again tomorrow."
  4. One `WriteBatch` using `batch.create()` for trip + cards with expiry; `AlreadyExists` → `created=False`.
- [ ] **Step 4:** Quota: for demo uids, one transaction reads `usage/{uid}/daily/{d}` and `usage/_demo/daily/{d}`, refuses if uid ≥ 3 or `aiCalls` ≥ 50, otherwise increments both. 429 `QUOTA_EXCEEDED` with the exact demo copy. Skip `rollback_quota` for demo. Change the non-demo message (now Chinese) to `Daily AI scan limit reached. You can fill the form in manually.`
- [ ] **Step 5: Verify** (needs O1; anonymous token from the Identity Toolkit `accounts:signUp` REST call):
  - start → `created:true`; again → `created:false`; 5 parallel starts on a fresh uid → one trip.
  - Firestore shows `expireAt` as `timestampValue` on the trip, a seeded card, and a card added afterwards through the API.
  - 4th extract in a day → 429 with the demo copy. Temporarily set `aiCalls` to 50 → a new uid's first extract → 429; restore the value.
  - Non-anonymous token on `/demo/start` → 403.
- [ ] **Step 6:** Commit `feat(backend): per-visitor demo sandbox with caps and expiry`.

### Task 3: The app builds and runs on web

**Files** (app/): Create `web/*` (`flutter create --platforms web .`), `web/sqlite3.wasm`, `web/drift_worker.js`, `lib/core/firebase_setup.dart`, `lib/features/trips/services/image_store.dart` + `_io` / `_web`, `lib/features/trips/presentation/widgets/stored_image.dart`, `lib/features/trips/services/notification_service_io.dart` + `_web`. Modify `env.dart`, `database.dart`, `extraction_provider.dart`, `image_compress_service.dart`, `card_api.dart`, `parking_form.dart`, `card_image_gallery.dart`, `card_image_strip.dart`, `return_day_parking_pin.dart`, `reminders_section.dart`, `notification_service.dart`, `place_actions.dart`, `auth_provider.dart`, `main.dart`, `pubspec.yaml`. Delete `image_storage_service.dart`.

**Interfaces – Produces:**
- `abstract class ImageStore { Future<String> save(List<int> bytes, String fileName, {String folder}); Future<Uint8List?> load(String relPath); }` and `ImageStore createImageStore()`; `null` = image gone. Web keeps bytes in a static map for the session.
- `StoredImage(relPath, {fit, cacheWidth})` widget; shows the existing "no longer on this device" placeholder on `null`.
- `ImageCompressService.compressImage(Uint8List bytes)`; `cardApi.extractFlight(tripId, Uint8List bytes, cardType, ...)`
- `NotificationStatus.unsupported` (web)
- `FirebaseOptions? firebaseWebOptions()` from `--dart-define`s `FIREBASE_API_KEY, FIREBASE_APP_ID, FIREBASE_SENDER_ID, FIREBASE_PROJECT_ID, FIREBASE_AUTH_DOMAIN`; null on Android (keeps `google-services.json`)

- [ ] **Step 1:** Generate the web target; `git diff` shows no changes outside `app/web` and `.metadata`.
- [ ] **Step 2:** Database via `drift_flutter` `driftDatabase`; native `databasePath` = documents dir + `triphub.sqlite`; web points at `sqlite3.wasm` and `drift_worker.js` from the releases matching the locked sqlite3/drift versions.
- [ ] **Step 3:** Move all `File` use behind `ImageStore`/`StoredImage`; compression and upload work on bytes (`XFile.readAsBytes`, `MultipartFile.fromBytes`).
- [ ] **Step 4:** Notifications by conditional export; on web every method is a no-op and `status()` is `unsupported`. Reminders section on web: rows still listed, no permission button, the exact web copy on top; `scheduled` rows read "Planned".
- [ ] **Step 5:** Web auth: Google uses `signInWithPopup(GoogleAuthProvider())`; `GoogleSignIn().signOut()` only on Android. `PlaceActions` uses only `https:`/`tel:` URLs on web.
- [ ] **Step 6: Verify.** `flutter analyze lib` adds no issues; `flutter build web --release` succeeds; in Chrome the login page renders with no console errors (signing in needs O2). Android: install the **previous** build, add a parking photo, install the new build over it → photo and trips still there (Review Focus 5); a scan and a reminder still work.
- [ ] **Step 7:** Commit `feat(app): web target`.

### Task 4: App Check on web

**Files:** Modify `app/pubspec.yaml`, `core/firebase_setup.dart`, `core/api_client.dart`.

- [ ] **Step 1:** Activate the reCAPTCHA v3 provider only on web and only if `--dart-define=RECAPTCHA_SITE_KEY` is non-empty; attach `X-Firebase-AppCheck` when a token is available; ignore any failure (monitor mode).
- [ ] **Step 2:** Replace the two `print` calls in `api_client.dart` with `debugPrint` guarded by `kDebugMode`, without response bodies (a public browser console must not carry trip data).
- [ ] **Step 3: Verify:** without the key, the app runs unchanged; the Android debug build passes. Commit `feat(app): App Check on web`.

### Task 5: Web-ready navigation and layout

**Files:** Modify `app.dart`, `trip_dao.dart`, `trip_repository.dart` + impl, `trip_provider.dart`. Create `lib/core/widgets/app_frame.dart`.

**Interfaces – Produces:** `tripByIdProvider(String tripId)` → `Stream<Trip?>`; `AppFrame({required Widget child})`

- [ ] **Step 1:** `/trips/:id` and `/trips/:id/edit` use `extra` when present, otherwise `tripByIdProvider` (spinner → page; missing after a fetch → "Trip not found" with a "My trips" button). Keep the target path through the auth redirect (`/login?from=`).
- [ ] **Step 2:** `MaterialApp.router(builder:)` wraps in `AppFrame`: above 600 px width, centre at 560 px on `surfaceContainerLow`, full height; below, pass-through.
- [ ] **Step 3: Verify** in Chrome at 390, 768 and 1440 px: no overflow stripes; dialogs and bottom sheets stay in the frame; refresh on a trip page shows that trip (needs O1/O2). Commit `feat(app): deep links and wide-screen frame`.

### Task 6: Try demo experience

**Files:** Modify `login_page.dart`, `auth_provider.dart`, `trip_provider.dart`, `trip_list_page.dart`, `trip_detail_page.dart`. Create `lib/data/remote/demo_api.dart`, `lib/features/demo/{demo_provider,demo_banner,server_wake_provider}.dart`.

**Interfaces**
- Consumes: `POST /api/v1/demo/start` (Task 2).
- Produces: `AuthController.signInAsDemo()`; `isDemoProvider` → `bool` (`user.isAnonymous`); `demoSeedProvider` → `Future<String?>` (tripId; null for real users); `serverWakeProvider` → `{waking, awake, unreachable}`

- [ ] **Step 1:** Login page: brand header, one-line pitch, demo button per Global Constraints, then email/Google under "Have an account?". The page scrolls.
- [ ] **Step 2:** `serverWakeProvider` (web) pings `GET /health` at startup with a 30 s limit. Any HTTP status → awake. Under 1.5 s show nothing; then "Waking up server…" on the login page and in the list skeleton; unreachable → "Server is not responding" + Retry. Login stays usable throughout.
- [ ] **Step 3:** For anonymous users the trip list awaits `demoSeedProvider` before its first fetch (on every app start, so an expired sandbox is refilled). First creation opens the demo trip directly. Seed failure → the backend's message + Retry, never an empty list.
- [ ] **Step 4:** `DemoBanner` above list and trip page: "Demo: your private sandbox, deleted after 7 days" + **Start over** (confirm → sign out → anonymous sign-in → fresh uid). Logout for a demo user gives the same warning.
- [ ] **Step 5: Verify** (needs O1/O2) in Chrome: land → demo trip with weather, Next-up countdown, parking, map and reminders in under 3 clicks; reload keeps it; two browser profiles don't see each other's edits; backend stopped → "Server is not responding", recovers on Retry; Start over gives an untouched trip. Commit `feat(app): try-demo flow`.

### Task 7: Sample tickets and readable AI errors

**Files:** Create `lib/features/demo/sample_ticket.dart`. Modify `extraction_provider.dart`, `flight_form.dart`.

**Interfaces – Produces:** `Future<Uint8List> renderSampleTicket(SampleTicket kind, DateTime today)` with `enum SampleTicket { boardingPass, roundTrip }` (PNG, 1200×700, marked "SAMPLE"); `Extraction.extractFromBytes(String tripId, String cardType, Uint8List bytes, {String? direction})`, also used by the camera/gallery path

- [ ] **Step 1:** Draw with `PictureRecorder`: fictional airline, real airports, full dates with year (today+20; round trip +20/+24). No passenger name or ticket number.
- [ ] **Step 2:** Demo users see "Try with a sample ticket" under Camera/Gallery; tapping shows both thumbnails. Hide Camera on desktop web (`kIsWeb` and `defaultTargetPlatform` not Android/iOS).
- [ ] **Step 3:** Map `DioException` to the backend's `error.message`, else "Could not read the ticket. Please try again or fill the form in manually." Never show `e.toString()`.
- [ ] **Step 4: Verify** with real AI: both samples fill the right airports, dates and local times (2 AI calls); over the cap shows the exact demo copy. Commit `feat(app): sample tickets`.

### Task 8: Deployment

**Files:** Create `.github/workflows/deploy-web.yml`, `app/web/_headers`. Modify `app/web/index.html` + `manifest.json` (title, description, Open Graph, icon, navy splash until first frame), `docs/SETUP.md`.

- [ ] **Step 1:** `_headers`: `X-Content-Type-Options: nosniff`, `Referrer-Policy: strict-origin-when-cross-origin`, `X-Frame-Options: DENY`; no COOP/COEP.
- [ ] **Step 2:** Workflow on push to `main` touching `app/**` or itself, plus manual run: Flutter 3.44.4, `pub get`, `build_runner`, `build web --release` with defines from repo **variables**, `cloudflare/wrangler-action` `pages deploy app/build/web --project-name=triphub --branch=main` using secrets `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`. `concurrency` cancels older runs.
- [ ] **Step 3:** SETUP.md: the O1–O6 steps, with the exact TTL command per collection group.
- [ ] **Step 4:** Commit `ci: deploy web demo to Cloudflare Pages`.
- [ ] **Step 5:** With owner approval (O7): deploy the backend with the SETUP.md command, keeping the instance caps; check `/health`, CORS from the real origin, weather and FAA.
- [ ] **Step 6:** With owner approval (O7): merge + push `main` → workflow green → the live site passes Task 6 Step 5 on desktop and on a phone.

### Task 9: Showcase assets and docs

**Files:** Modify `README.md`, `ARCHITECTURE.md`, `UI_STRUCTURE.md`, `docs/PROGRESS.md`, `docs/RESUME.md`, `PLAN.md` status line. Create `docs/images/*.gif`.

- [ ] **Step 1:** Record the live demo at 390×844 with Playwright + ffmpeg: `scan.gif`, `next-up.gif`, `live-data.gif`, `share.gif` (each ≤ 3 MB). Retake the four still screenshots from the demo trip.
- [ ] **Step 2:** README: **Try it live** link on top, GIF table, demo-sandbox sequence diagram (visitor → anonymous auth → `/demo/start` → Firestore TTL), demo caps in the cost table, Phase 3 row ✅. Validate the Mermaid.
- [ ] **Step 3:** Update the remaining docs; `docs/RESUME.md` points at Phase 4. Commit `docs: web demo showcase`.

---

## Owner steps

| # | Step | Needed by |
|---|---|---|
| O1 | Firebase console → Authentication → enable **Anonymous** | Task 2 verify |
| O2 | Firebase console → add a **Web app**; pass on the config values (not secret) | Task 3 sign-in |
| O3 | Authorized domains: add `triphub.vectorlab.me` | Task 8 |
| O4 | App Check: reCAPTCHA v3 key for the web app | Launch (optional) |
| O5 | Firestore TTL on `expireAt` for collection groups `trips, flights, parking, rentals, hotels, spots, idempotency, daily` | Task 8 |
| O6 | Cloudflare Pages project `triphub` + custom domain; API token (Pages: Edit) → GitHub secrets | Task 8 |
| O7 | Approve backend deploy and push to `main` | Task 8 |
| O8 | Record the 60 s video | Task 9 |

Tasks 1, 3, 4, 5 can be built without waiting; 2, 6, 7 can be coded and then verified after O1/O2.

## Cost review

| Item | Bound |
|---|---|
| AI | 50 demo calls/day, not refundable |
| Firestore | 200 seeds × ~13 writes + edits; free tier 20k writes/day. TTL deletes are billed as deletes (20k/day free) |
| Pages, anonymous auth, reCAPTCHA v3 | free tiers |
| GitHub Actions | private repo: 2,000 free minutes/month |
| Cloud Run | unchanged caps |
