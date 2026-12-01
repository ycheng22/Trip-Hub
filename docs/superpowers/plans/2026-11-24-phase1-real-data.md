# Phase 1: Real Data & Missing Pieces — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Remove every fake or placeholder from the trip page. Add real weather, real FAA airport status, a real route map, navigate/ride/call buttons, the original-image tab, and trip dates derived from cards.

**Architecture:** The backend gets three small read-only endpoints (airports, weather, FAA). Each has an in-memory TTL cache and a kill-switch gate, and calls free public sources. Flutter adds one `ExternalDataApi`, Riverpod providers, and focused widgets that plug into the existing `trip_detail_page.dart`. Images stay device-local in a new Drift table.

**Tech Stack:** FastAPI + httpx, Flutter + Riverpod + Drift, `url_launcher` (new), Natural Earth 110m land outline (public domain) as a bundled asset.

**Spec:** `docs/superpowers/specs/2026-11-24-triphub-showcase-design.md` (Phase 1, §5 1.1–1.6)

## Global Constraints

- No automated tests (owner preference). Every task is verified by `curl` against local uvicorn or by running the app on the Android emulator/device.
- All new external HTTP calls: 5s connect / 10s total timeout, at most 2 retries, then degrade.
- Weather cache 1h; FAA cache 5 min; FAA data older than 15 min → `unavailable`.
- Gate weather on `config_service.is_weather_enabled` and FAA on `config_service.is_faa_enabled`. When disabled, return 503 `{"error":{"code":"FEATURE_DISABLED",...}}`.
- Never show "normal" when a fetch or parse fails. Failure is always a distinct `unavailable` state.
- FAA UI disclaimer, exact copy: `Airport-level status. Not your specific flight.`
- No hardcoded colors in new widgets. Use `Theme.of(context).colorScheme` and the `SemanticColors` extension (`statusNormal`, `dataUnavailable`, `deadlineCritical`, `timeUnconfirmed`).
- Logs: never log query values (airport codes are OK, flight/confirmation values are not). The existing middleware already logs path only.
- Commit after each task with a conventional-commit message ending in `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

## Review Focus

1. **FAA GA-only closures**: the live feed lists closures like `AD AP CLSD TO NON SKED TRANSIENT GA ACFT` for LAX/SAN/LAS. These must NOT show as an event for airline passengers. Task 2 filters them.
2. **Non-US or unknown airport** (e.g. `LHR`, typo `XXX`): FAA returns `unavailable` with reason `not_covered` (non-US) or 404 (unknown), never `normal`. Weather still works for any airport in `airports.json`.
3. **Flight more than 7 days out, or already departed**: the weather widget is not rendered at all (no request made). FAA is only rendered on departure day ±1 in airport local time.
4. **Drift migration wipes local-only data**: the current `onUpgrade` drops all tables. Task 6 must change it so `card_images` (local-only, unrecoverable) survives this and future upgrades.
5. **Trip with no cards that have times**: derived dates fall back to the trip's own dates, then to "Dates not set". No crash on empty lists.

---

### Task 1: Backend — airports + weather endpoints

**Files:**
- Create: `backend/app/services/http_client.py`, `backend/app/services/weather_service.py`, `backend/app/api/v1/routes_external.py`
- Modify: `backend/app/main.py` (include router), `backend/pyproject.toml` (move `httpx>=0.27.0` into main `dependencies`)

**Interfaces:**
- Consumes: `airport_service.get_airport(iata) -> AirportInfo | None`, `config_service.is_weather_enabled`
- Produces:
  - `GET /api/v1/airports?codes=CLT,LGA` → `{"data": [{"iata","name","city","country","lat","lng","ianaTimeZone"}]}` (unknown codes omitted; max 10 codes)
  - `GET /api/v1/weather?iata=CLT&at=2026-11-28T17:43:00Z` → `{"data": {"iata","at","tempF","weatherCode","condition","precipProbability","windMph","source":"open-meteo"}}`; 404 `AIRPORT_NOT_FOUND`; 422 if `at` is in the past or > 7 days out; 503 `FEATURE_DISABLED` / `UPSTREAM_UNAVAILABLE`
  - `http_client.get_with_retry(url: str, params: dict | None = None) -> httpx.Response` (shared by Task 2)

- [ ] **Step 1: `http_client.get_with_retry`.** Module-level `httpx.AsyncClient(timeout=httpx.Timeout(10.0, connect=5.0))`. Up to 2 retries on `httpx.TransportError` or 5xx, then raise `UpstreamUnavailable(Exception)` (define it in the same file).
- [ ] **Step 2: `WeatherService.get_hourly(airport: AirportInfo, at: datetime) -> dict`.** Call `https://api.open-meteo.com/v1/forecast` with `latitude, longitude, hourly=temperature_2m,weather_code,precipitation_probability,wind_speed_10m, timezone=GMT, temperature_unit=fahrenheit, wind_speed_unit=mph, start_date=end_date=<at UTC date>`. Pick the hour equal to `at` floored to the hour (UTC). Cache key `(iata, at floored to hour)`, TTL 3600s, in a plain dict with expiry. Map WMO code → `condition` string: 0 Clear, 1–3 Partly cloudy, 45/48 Fog, 51–57 Drizzle, 61–67 Rain, 71–77 Snow, 80–82 Showers, 85–86 Snow showers, 95–99 Thunderstorm.
- [ ] **Step 3: Routes in `routes_external.py`** using the existing `AppError` for 404/422/503. Include the router in `main.py` with `prefix="/api/v1", tags=["external"]`.
- [ ] **Step 4: Verify.** Run `cd backend && uvicorn app.main:app --reload` and, with a real ID token in `$T`:
  `curl -H "Authorization: Bearer $T" "localhost:8000/api/v1/weather?iata=CLT&at=<tomorrow 17:00Z>"` → 200 with a numeric `tempF`.
  `...?iata=ZZZ...` → 404. `...at=<yesterday>` → 422. `curl ".../airports?codes=CLT,LGA,ZZZ"` → 2 items.
- [ ] **Step 5: Commit** `feat(backend): add airports and weather endpoints (Open-Meteo, 1h cache)`

---

### Task 2: Backend — FAA airport status endpoint

**Files:**
- Create: `backend/app/services/faa_service.py`
- Modify: `backend/app/api/v1/routes_external.py`

**Interfaces:**
- Consumes: `get_with_retry`, `UpstreamUnavailable` (Task 1), `airport_service`, `config_service.is_faa_enabled`
- Produces: `GET /api/v1/faa/{iata}` →
  ```json
  {"data": {"iata":"SFO","state":"normal|events|unavailable","reason":null|"not_covered"|"upstream_error"|"stale",
            "updatedAt":"<feed Update_Time as ISO UTC>|null",
            "events":[{"type":"ground_stop|ground_delay|departure_delay|arrival_delay|closure",
                       "reason":"wind","avgDelay":"2 hours and 4 minutes"|null,"maxDelay":"..."|null,
                       "trend":"Increasing"|null,"endTime":"..."|null}]}}
  ```
  404 for an unknown airport.

- [ ] **Step 1: `FaaService.fetch_all() -> tuple[datetime, dict[str, list[dict]]]`.** GET `https://nasstatus.faa.gov/api/airport-status-information`, parse with `xml.etree.ElementTree`. Index events by `ARPT`. Parse defensively (missing tags → `None`, unknown `Delay_type` names ignored). Tags observed on 2026-11-24:
  - `Ground_Delay_List/Ground_Delay/{ARPT,Reason,Avg,Max}` → `ground_delay`
  - `Ground_Stop_List/Program/{ARPT,Reason,End_Time}` → `ground_stop` (not present in sample; confirm when one occurs)
  - `Arrival_Departure_Delay_List/Delay/{ARPT,Reason}` + `Arrival_Departure[@Type]/{Min,Max,Trend}` → `departure_delay`/`arrival_delay` (`avgDelay` = Min, `maxDelay` = Max)
  - `Airport_Closure_List/Airport/{ARPT,Reason,Start,Reopen}` → `closure`, **skipped when `Reason` contains `TRANSIENT GA` or `NON SKED`** (Review Focus 1)
  - `Update_Time` like `Wed Nov 25 02:59:12 2026 GMT` → parse with `%a %b %d %H:%M:%S %Y GMT`.
  Cache the whole parsed feed for 300s (one upstream call serves all airports).
- [ ] **Step 2: `FaaService.status_for(airport: AirportInfo) -> dict`.** `country != "US"` → `unavailable/not_covered`. Fetch error → `unavailable/upstream_error`. `updatedAt` older than 15 min → `unavailable/stale`. No events → `normal`. Otherwise `events`.
- [ ] **Step 3: Route** `GET /faa/{iata}` with the 404 and kill-switch gate.
- [ ] **Step 4: Verify.** `curl .../faa/SFO` → `events` when the live feed has SFO, else `normal`. `.../faa/LAX` → must NOT contain a `closure` for the GA-only notice. `.../faa/LHR` → `unavailable`/`not_covered`. Temporarily point the URL at `https://nasstatus.faa.gov/bad` → `unavailable`/`upstream_error`; revert.
- [ ] **Step 5: Commit** `feat(backend): add FAA airport status endpoint with GA-closure filter`

---

### Task 3: Flutter — weather & FAA widgets on flight items (replace mock)

**Files:**
- Create: `app/lib/data/remote/external_data_api.dart`, `app/lib/data/remote/dto/external_dtos.dart`, `app/lib/features/trips/providers/external_data_provider.dart`, `app/lib/features/trips/presentation/widgets/faa_status_strip.dart`
- Modify: `app/lib/features/trips/presentation/widgets/weather_card.dart` (rewrite as `WeatherStrip`), `app/lib/features/trips/presentation/trip_detail_page.dart` (remove the destination `WeatherCard` block at the top of the ListView; render strips inside the `FlightCard` branch of `_buildCardItem`), `app/lib/core/providers/feature_flags_provider.dart` (defaults → `true` for all three)

**Interfaces:**
- Consumes: Task 1/2 endpoints; `apiClientProvider`
- Produces:
  - `class ExternalDataApi { Future<List<AirportDto>> airports(List<String> codes); Future<WeatherDto> weather(String iata, DateTime atUtc); Future<FaaStatusDto> faa(String iata); }` + `@Riverpod(keepAlive: true) ExternalDataApi externalDataApi(Ref)`
  - Plain Dart DTOs with `fromJson` (no freezed needed): `AirportDto{iata,name,city,country,lat,lng,ianaTimeZone}`, `WeatherDto{tempF,weatherCode,condition,precipProbability,windMph}`, `FaaStatusDto{state,reason,updatedAt,events: List<FaaEventDto>}`, `FaaEventDto{type,reason,avgDelay,maxDelay,trend,endTime}`
  - Providers: `airportsProvider(String codesCsv) -> Future<List<AirportDto>>`, `weatherProvider(String iata, DateTime atUtc) -> Future<WeatherDto>`, `faaStatusProvider(String iata) -> Future<FaaStatusDto>`
  - Widgets: `WeatherStrip({required String iata, required DateTime atUtc, required String label})`, `FaaStatusStrip({required String iata})`

- [ ] **Step 1: API + DTOs + providers.** Errors map to `AsyncError`; widgets handle them.
- [ ] **Step 2: `WeatherStrip`.** One compact row: icon by `weatherCode`, `"$label · 64°F · Rain · 40%"`. Loading → thin skeleton row. Error → `"Weather unavailable"` in `SemanticColors.dataUnavailable`.
- [ ] **Step 3: `FaaStatusStrip`.**
  - `normal` → check icon + `"No FAA delays reported at SFO"` in `statusNormal`.
  - `events` → one line per event in `deadlineCritical`, e.g. `"Ground delay · wind · avg 2 hours and 4 minutes"`.
  - `unavailable` → `"FAA status unavailable"` in `dataUnavailable`.
  - Always followed by the exact disclaimer copy in `bodySmall`.
- [ ] **Step 4: Render rules in `_buildCardItem` (FlightCard).** Weather for the departure airport at `scheduledDeparture` and the arrival airport at `scheduledArrival`, each only when `now < time <= now + 7 days` and the flag is on. FAA for the departure airport only when the departure local date (converted with `scheduledDeparture.ianaTimeZone` via the `timezone` package) is within ±1 day of today in that zone and the flag is on. Missing airport or time → render nothing.
- [ ] **Step 5: Verify on emulator.** Create a flight CLT→SFO departing tomorrow. Both weather rows show real values, different for each city. The FAA strip shows and matches `curl .../faa/CLT`. Change the departure to 10 days out → no weather, no FAA. Use airplane mode on the backend side (stop uvicorn) → "unavailable" text, no crash. `grep -rn "72°F" app/lib` → no hits.
- [ ] **Step 6: Commit** `feat(app): real weather and FAA status on flight items`

---

### Task 4: Flutter — route map (replace placeholder)

**Files:**
- Create: `app/tool/build_world_outline.py` (one-off script, not shipped), `app/assets/maps/world_110m.json`, `app/lib/features/trips/presentation/widgets/route_map.dart`
- Modify: `app/pubspec.yaml` (assets entry), `trip_detail_page.dart` (show `RouteMap` under the hero when ≥1 flight has both airports and `enableStaticMap`; delete `_buildMapPlaceholder`)

**Interfaces:**
- Consumes: `airportsProvider` (Task 3)
- Produces: `RouteMap({required List<(String from, String to)> legs})`

- [ ] **Step 1: Asset.** The script downloads Natural Earth `ne_110m_land.geojson` and writes `{"polygons": [[[lng,lat],...], ...]}`, rounded to 1 decimal place and with consecutive duplicate points dropped. Target < 300 KB. Commit the script and the JSON.
- [ ] **Step 2: `RouteMap`.**
  - Load the asset once (cache in a static `Future`).
  - Resolve airports via `airportsProvider(codes.join(','))`.
  - Bounding box of all airports, padded by 15% (minimum span 20° lng × 12° lat), aspect-locked to the widget (height 160).
  - Equirectangular projection. `CustomPainter` fills land with `surfaceContainerHighest`, coastline stroke `outline`, each leg as a quadratic Bézier arc (control point offset perpendicular by 20% of the leg length) in `primary`, airport dots in `primary` with IATA labels in `labelSmall`.
  - Loading → same-height skeleton. Airport lookup fails → hide the widget.
- [ ] **Step 3: Verify.** CLT→LGA + LGA→CLT → US East Coast map with one arc each way, labels readable. Add LAX→NRT → the map widens to the Pacific. A trip with no flights → no map, no gap.
- [ ] **Step 4: Commit** `feat(app): route map from bundled world outline`

---

### Task 5: Flutter — Navigate / Uber / Lyft / Call actions

**Files:**
- Create: `app/lib/features/trips/presentation/widgets/place_actions.dart`
- Modify: `app/pubspec.yaml` (add `url_launcher`), `app/android/app/src/main/AndroidManifest.xml` (`<queries>` for `https` VIEW, `tel` DIAL, packages `com.ubercab`, `me.lyft.android`), `trip_detail_page.dart` (add `PlaceActions` to hotel, parking, rental (pickup address), and spot items)

**Interfaces:**
- Produces: `PlaceActions({required String? address, String? phone})`. Renders nothing when both are null/empty.

- [ ] **Step 1: Implement.** A row of tonal icon buttons:
  - Navigate → `https://www.google.com/maps/search/?api=1&query=<urlencoded address>`
  - Uber → `uber://?action=setPickup&pickup=my_location&dropoff[formatted_address]=<enc>`, falling back to `https://m.uber.com/ul/?action=setPickup&pickup=my_location&dropoff[formatted_address]=<enc>`
  - Lyft → `lyft://ridetype?id=lyft`, falling back to `https://ride.lyft.com/`
  - Call → `tel:<phone>` (only when phone is set)
  - Use `launchUrl(..., mode: LaunchMode.externalApplication)`. If it returns false or throws, copy the address/phone to the clipboard and show the snackbar `"Copied to clipboard"`.
- [ ] **Step 2: Verify on device.** Each button opens the right app; uninstall/disable Uber → the browser fallback opens. A hotel with a phone shows Call and dials. A spot with no address shows no row.
- [ ] **Step 3: Commit** `feat(app): navigate, ride and call actions on place cards`

---

### Task 6: Flutter — Original image tab for flights

**Files:**
- Modify: `app/lib/data/local/tables.dart` (add `CardImagesTable`), `app/lib/data/local/database.dart` (register table, `schemaVersion => 3`, safe migration), `app/lib/data/local/daos/card_daos.dart` (add `CardImagesDao`), `app/lib/data/repositories/card_repository_impl.dart` + `app/lib/features/trips/providers/card_controller.dart` (`saveFlight` returns the saved card id), `app/lib/features/trips/presentation/cards/flight_form.dart` (record images after save; tabs)
- Create: `app/lib/features/trips/presentation/widgets/card_image_gallery.dart`

**Interfaces:**
- Produces:
  - `CardImagesTable { TextColumn cardId; TextColumn relPath; DateTimeColumn createdAt; primaryKey {cardId, relPath} }`
  - `CardImagesDao.addImage(String cardId, String relPath)`, `Stream<List<String>> watchImages(String cardId)`
  - `Future<String> CardRepositoryImpl.saveFlight(String tripId, FlightCard card)` and the same on `CardController.saveFlight`, returning `response.id`
  - `CardImageGallery({required String cardId})`

- [ ] **Step 1: Migration (Review Focus 4).** Replace drop-all with: `if (from < 3) await m.createTable(cardImagesTable);` and keep the drop-and-recreate only for the server-synced tables (loop `allTables` excluding `cardImagesTable`). Add a code comment: card_images is local-only and must never be dropped.
- [ ] **Step 2: Return ids from `saveFlight`** and update callers in `flight_form.dart` (lines ~167, 168, 197).
- [ ] **Step 3: Record images.** After a successful save in `flight_form.dart`, if `_scannedImagePath != null`, call `addImage(savedId, _scannedImagePath!)` for each saved card. For a round-trip scan, the same image goes to both cards.
- [ ] **Step 4: Tabs.** When `existingCard != null`, wrap the form body in `DefaultTabController(length: 2)` with tabs `Details` | `Original`. `CardImageGallery` shows a `PageView` of `Image.file` resolved via `ImageStorageService.getFileFromRelativePath`. A missing file shows a placeholder with the copy `Image no longer on this device`. No images → `No original images yet. Scan a ticket to add one.`
- [ ] **Step 5: Verify on device.** Scan a boarding pass → save → reopen the flight → the Original tab shows it. Kill and relaunch → still there. Delete the file via `adb shell rm` → placeholder text. Bump the schema in a scratch build to confirm images survive the upgrade.
- [ ] **Step 6: Commit** `feat(app): original image tab for flight cards`

---

### Task 7: Flutter — derived trip dates & better list subtitle

**Files:**
- Create: `app/lib/features/trips/services/trip_summary.dart`
- Modify: `trip_detail_page.dart` (`_buildTripHero` uses the summary), `app/lib/features/trips/presentation/trip_list_page.dart` (subtitle)

**Interfaces:**
- Produces:
  ```dart
  class TripSummary { final DateTime? startUtc; final DateTime? endUtc; final String? routeLabel; }
  TripSummary summarizeTrip(Trip trip, List<TripCard> cards);
  ```
  - `startUtc` = min over card start times (flight `scheduledDeparture`, parking `entryTime`, rental `pickupTime`, hotel `checkInTime`), else `trip.departureTime`
  - `endUtc` = max over card end times (`scheduledArrival`, `exitTime`, `returnTime`, `checkOutTime`), else `trip.arrivalTime`
  - `routeLabel` = first DEPARTURE flight `"CLT → LGA"` (if no direction, the earliest flight), else `trip.destination`

- [ ] **Step 1: Implement `summarizeTrip`.** Pure function; empty `cards` → falls back to the trip fields (Review Focus 5).
- [ ] **Step 2: Hero.** Date row shows `Sep 4 – Sep 9, 2026` from the summary; "Dates not set" only when both are null. The "Upcoming / Past Trip" badge uses `endUtc ?? startUtc`.
- [ ] **Step 3: List subtitle.** `"CLT → LGA · Sep 4–9 · in 12 days"` (`today` / `in N days` / `ongoing` / `past`). The list page watches `tripCardsProvider(tripId)` per tile, which is already cached in Drift. If cards aren't loaded yet, show `trip.destination`.
- [ ] **Step 4: Verify.** Trip "test1" with flights Sep 4 / Sep 9 and no trip dates → hero shows `Sep 4 – Sep 9, 2026`, list shows `CLT → LGA · …`. A new empty trip → "Dates not set", no crash.
- [ ] **Step 5: Commit** `feat(app): derive trip dates and route from itinerary`

---

## Phase 1 done when

All 7 tasks are verified. On a real phone, a trip with flights tomorrow shows real weather for both cities, FAA status for the departure airport, a route map, working Navigate/Uber/Call buttons, an Original tab with the scanned ticket, and correct dates. `grep -rn "Mock\|72°F\|View on Map" app/lib` returns nothing.

Phase 2 (timeline, Next-up banner, checklist) and Phase 3 (web demo) get their own plans after this lands.
