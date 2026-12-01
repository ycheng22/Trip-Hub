# Phase 2: Timeline, Next-up, Checklist & Working Reminders — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Turn the trip page into a chronological, correctly time-zoned timeline with a live "Next up" banner, a reminders section that actually fires, a colored-note checklist, and a return-day parking pin.

**Architecture:** One new shared piece, `TripZones` (which IANA zone applies to each card's times), underpins everything: forms enter/store times in that zone, the timeline groups by that zone's local day, and the banner/reminders format in it. New logic lives in small pure-Dart files (`timeline_builder`, `next_up_calculator`, `reminder_builder`) plus focused widgets; `trip_detail_page.dart` only wires them. The checklist is a new array on the Trip document (backend + Drift column).

**Tech Stack:** Flutter + Riverpod + Drift + `timezone` (already present), `flutter_timezone` (new, device IANA zone), `flutter_local_notifications`; FastAPI + Pydantic + Firestore.

**Spec:** `docs/superpowers/specs/2026-11-24-triphub-showcase-design.md` (Phase 2, §5 2.1–2.4) plus the time-zone defects recorded at the end of Phase 1.

## Global Constraints

- No automated tests (owner preference, `~/.claude/CLAUDE.md`). Verify every task on the Android emulator (`emulator-5554`, API 37, timezone America/New_York) against the local backend (`backend/venv/Scripts/uvicorn app.main:app --port 8000`, app run with `--dart-define=API_URL=http://10.0.2.2:8000`), and with `flutter analyze lib` showing no new errors/warnings.
- Create test data through the app's own forms. Scripted writes/deletes to Firestore may be refused by the permission classifier; if blocked, stop and ask, do not work around it.
- Colors only from `Theme.of(context).colorScheme` and the `SemanticColors` extension (`statusNormal`, `dataUnavailable`, `deadlineCriticalBase/Highlight`, `timeUnconfirmed`, `noteRedBase/noteRedText`, `noteAmberBase/noteAmberText`, `noteBlueBase/noteBlueText`). No hardcoded colors in new widgets.
- Times: every time is stored as `TimeTriplet{utcInstant, ianaTimeZone, rawLocalText, confirmedByUser}`. Never store `ianaTimeZone: 'UTC'` for a user-typed wall-clock time. Never infer a missing year or zone silently: when a zone is derived, show it in the field label.
- Reminders fire only for `confirmedByUser == true` times (final plan). Copy for the unconfirmed state, exact: `Time unconfirmed, reminder not set`.
- Bag-drop offset stays 45 min (domestic default, unchanged). International detection is out of scope.
- Free tier only; no new paid services. Logs never contain field values.
- Work on branch `feat/phase2-timeline` cut from `main`. One commit per task, message ending `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`. Do not push.

## Review Focus

1. **DST gaps/overlaps:** typing `2026-03-08 02:30` for an `America/New_York` airport (a non-existent local time) must not crash; it saves a valid instant (Task 2 verification).
2. **Day grouping near midnight across zones:** a flight at `2026-11-26T07:30Z` in `America/Los_Angeles` (23:30 on Nov 25) appears under **Nov 25**, not Nov 26 (Task 5 verification).
3. **Trips with no timed cards, only spots, or only past events:** timeline shows "No date yet"/"Ideas", banner hidden, reminders section says there is nothing to schedule — no crash, no empty gaps (Tasks 4, 5, 6).
4. **Notification permission or exact-alarm permission denied:** reminders section shows the permission-missing state with a working "Enable notifications" button; when only exact alarms are denied, reminders still fire (inexact) (Task 3, 6).
5. **Checklist emptiness:** deleting every item persists `[]` and stays empty (does not snap back to defaults); `null` (never touched) shows defaults; a 201-character item or a 51st item is rejected by the backend with 422 (Tasks 8, 9).

---

### Task 1: Time-zone foundation (`TripZones`)

**Files:**
- Modify: `app/pubspec.yaml` (add `flutter_timezone`), `app/lib/core/time/zoned_time.dart`
- Create: `app/lib/features/trips/services/trip_zones.dart`

**Interfaces:**
- Consumes: `formatLocalTime`, `parseLocalTime` (existing, `zoned_time.dart`); `airportsProvider(String codesCsv)`, `AirportDto.ianaTimeZone` (`external_data_provider.dart`); `tripCardsProvider(String tripId)`; `FlightCard`, `TripCard`.
- Produces (`zoned_time.dart`):
  - `String formatZoned(DateTime utc, String ianaZone, {String pattern = 'MMM d, h:mm a'})` → e.g. `Sep 4, 5:43 PM EDT` (pattern + `' '` + zone abbreviation such as `tz.TZDateTime.timeZoneName`).
  - `DateTime localDate(DateTime utc, String ianaZone)` → `DateTime.utc(y, m, d)` of the wall-clock date in that zone.
  - `Future<String> deviceZoneId()` → device IANA id via `flutter_timezone`, cached, `'UTC'` on failure.
- Produces (`trip_zones.dart`):
  ```dart
  class TripZones {
    const TripZones({required this.airportZones, required this.flights, required this.deviceZone});
    final Map<String, String> airportZones;   // IATA -> IANA
    final List<FlightCard> flights;           // non-deleted, ordered by scheduledDeparture
    final String deviceZone;
    String zoneForFlightTime(FlightCard f, {required bool arrival});
    String zoneForCard(TripCard card, {bool isEnd = false});
  }
  @riverpod Future<TripZones> tripZones(Ref ref, String tripId)
  ```
  Rules: flight time zone = `airportZones[airport]` → else triplet zone if not `'UTC'` → else `deviceZone`. Parking → zone of the outbound flight's **departure** airport; rental and hotel → zone of the outbound flight's **arrival** airport (outbound = first `direction == 'DEPARTURE'`, else earliest flight); spot or no flights → `deviceZone`.

- [ ] **Step 1:** `cd app && flutter pub add flutter_timezone`; read its API (`flutter_timezone` returns the IANA id; newer majors return an info object with `.identifier`) and implement `deviceZoneId()` accordingly.
- [ ] **Step 2:** Implement `formatZoned` and `localDate` in `zoned_time.dart` (unknown zone falls back to UTC, as `formatLocalTime` does).
- [ ] **Step 3:** Implement `TripZones` and `tripZonesProvider`: watch `tripCardsProvider(tripId)`, collect up to 10 distinct flight airport codes, one `airportsProvider(codesCsv)` call, tolerate lookup failure (empty map).
- [ ] **Step 4:** Verify: `flutter analyze lib` clean; temporarily log `TripZones` for trip "test1" on the emulator → `{CLT: America/New_York, LGA: America/New_York}`; remove the log.
- [ ] **Step 5:** Commit `feat(app): add TripZones and zoned time helpers`.

---

### Task 2: Zone-correct time entry and time confirmation in all four forms

**Files:**
- Create: `app/lib/features/trips/presentation/widgets/time_confirm_switch.dart`
- Modify: `app/lib/features/trips/presentation/cards/hotel_form.dart`, `car_rental_form.dart`, `parking_form.dart`, `flight_form.dart`

**Interfaces:**
- Consumes: `tripZonesProvider`, `TripZones.zoneForCard`, `formatLocalTime`, `parseLocalTime`, `formatZoned` (Task 1).
- Produces: `TimeConfirmSwitch({required bool value, required ValueChanged<bool> onChanged})` — a `SwitchListTile`, title `These times are correct`, subtitle `Reminders only fire for times you confirm.`

- [ ] **Step 1:** In hotel/rental/parking forms replace the UTC-ISO text boxes with wall-clock text `yyyy-MM-dd HH:mm` in the card's zone (`zoneForCard(card, isEnd:)`), same pattern as `flight_form.dart` (`_toTriplet`-style helper, `parseLocalTime`, `ianaTimeZone` stored = that zone, never `'UTC'`). Labels show the zone abbreviation, e.g. `Check-in (EDT local, e.g. 2026-09-04 15:00)`. Add the same invalid-text validator message as the flight form.
- [ ] **Step 2:** Add `TimeConfirmSwitch` to all four forms. Initial value = the existing card's `confirmedByUser` (any time field), `false` for new cards and for AI-scanned flights. On save set `confirmedByUser` on every triplet from the switch. Saving with the switch off is allowed.
- [ ] **Step 3:** Verify on emulator: add a hotel `2026-12-01 15:00` check-in → opens back as `2026-12-01 15:00`; Firestore document (read via the app's edit screen, not a script) keeps the same local text and the detail tile shows `3:00 PM EST`. Type `2026-03-08 02:30` as a flight departure from CLT → saves without crash (Review Focus 1). Type `abc` → validator message shown.
- [ ] **Step 4:** Commit `feat(app): zone-correct time entry and confirmation in card forms`.

---

### Task 3: Make reminders actually schedule (diagnose, fix, verify on emulator)

**Files:**
- Modify: `app/lib/features/trips/services/notification_service.dart`, `app/lib/main.dart`, `app/lib/features/trips/providers/notification_provider.dart`

**Interfaces:**
- Produces:
  ```dart
  enum NotificationStatus { ready, exactAlarmMissing, notificationsDenied }
  class NotificationService { Future<NotificationStatus> status(); Future<void> requestPermissions(); ... }
  @riverpod Future<NotificationStatus> notificationStatus(Ref ref)
  ```
  `ready` = notifications allowed and exact alarms allowed; `exactAlarmMissing` = notifications allowed but exact alarms not (reminders still fire, inexact); `notificationsDenied` = nothing is scheduled. Replace the existing `bool get hasPermission` usages (`trip_detail_page.dart`) with `status != notificationsDenied`.

- [ ] **Step 1:** Reproduce the problem first: on the emulator save a hotel whose confirmed checkout is tomorrow, then `adb shell dumpsys alarm | grep com.triphub.app`. Expected today: no alarm (the plugin returns early because exact-alarm permission is required for `_permissionGranted`). Record what you see in the commit message.
- [ ] **Step 2:** `_schedule` uses `AndroidScheduleMode.exactAllowWhileIdle` when exact alarms are allowed, else `AndroidScheduleMode.inexactAllowWhileIdle`; only `notificationsDenied` skips scheduling. Call `NotificationService().init()` in `main.dart` after Firebase init so permissions are requested at launch.
- [ ] **Step 3:** Verify: create a flight whose confirmed departure is `now + 24h + 2min` (via the app form). Within ~3 minutes `adb shell dumpsys notification --noredact | grep -A4 com.triphub.app` shows a `Flight Check-in` notification. Revoke notifications in system settings → no crash, `status()` returns `notificationsDenied`.
- [ ] **Step 4:** Commit `fix(app): reminders schedule without exact-alarm permission`.

---

### Task 4: Next-up calculator and banner

**Files:**
- Create: `app/lib/features/trips/services/next_up_calculator.dart`, `app/lib/features/trips/providers/minute_ticker_provider.dart`, `app/lib/features/trips/presentation/widgets/next_up_banner.dart`
- Modify: `app/lib/features/trips/presentation/trip_detail_page.dart` (banner at the top of the list, under the hero/map)

**Interfaces:**
- Consumes: `TripZones`, `formatZoned`, `NotificationCalculator` offsets (24 h check-in, 45 min bag drop).
- Produces:
  ```dart
  enum NextUpKind { checkIn, bagDrop, departure, carPickup, carReturn, hotelCheckIn, hotelCheckOut }
  class NextUp { final NextUpKind kind; final String title; final DateTime atUtc; final String zone;
                 final bool isDeadline; final bool confirmed; final String cardId; }
  class NextUpCalculator { static NextUp? pick(List<TripCard> cards, DateTime nowUtc, TripZones zones); }
  String formatCountdown(Duration d);            // "in 52 min", "in 3h 10m", "in 2 days"
  @riverpod Stream<DateTime> minuteTicker(Ref ref) // emits now (UTC) every 30 s
  class NextUpBanner extends ConsumerWidget { NextUpBanner({required String tripId, required List<TripCard> cards, required void Function(String cardId) onOpenCard}) }
  ```
  `pick` returns the earliest candidate with `atUtc >= nowUtc` among: flight check-in (dep−24h), bag drop (dep−45min, only `hasCheckedBag == true`, `isDeadline: true`), departure, car pickup, car return, hotel check-in, hotel check-out; works whether or not times are confirmed (`confirmed` is reported). Titles: `Check-in opens`, `Bag drop closes`, `Flight 3134 departs`, `Pick up Hertz car`, `Return Hertz car`, `Hotel check-in`, `Hotel check-out`. Banner shows title, local time in `zone` (`formatZoned`), countdown; deadline uses `deadlineCriticalBase/Highlight`; unconfirmed adds a `timeUnconfirmed` warning line `Time unconfirmed, reminder not set`; tap calls `onOpenCard`. Renders nothing when `pick` is null.

- [ ] **Step 1:** Implement calculator, `formatCountdown`, ticker provider.
- [ ] **Step 2:** Implement `NextUpBanner` and mount it in `trip_detail_page.dart`; `onOpenCard` reuses `_openCardEdit`.
- [ ] **Step 3:** Verify on emulator: trip with a checked-bag flight tomorrow → `Bag drop closes … in 1 day`-style text in red; wait one minute and see the countdown tick; trip with only past events and a spots-only trip → no banner, no crash (Review Focus 3); unconfirmed flight shows the warning line.
- [ ] **Step 4:** Commit `feat(app): next-up banner`.

---

### Task 5: Chronological timeline with correctly zoned tiles

**Files:**
- Create: `app/lib/features/trips/services/timeline_builder.dart`, `app/lib/features/trips/presentation/widgets/timeline_section.dart`
- Modify: `app/lib/features/trips/presentation/trip_detail_page.dart` (replace the "Itinerary"/"Past Items" lists with `TimelineSection`; tile time strings use `formatZoned` + `TripZones`)

**Interfaces:**
- Consumes: `TripZones`, `localDate`, `formatZoned`, `TripCard.isPast` (existing extension).
- Produces:
  ```dart
  class TimelineEntry { final TripCard card; final DateTime sortUtc; final String zone; }
  class TimelineDay { final DateTime date; /* wall-clock date as DateTime.utc(y,m,d) */ final List<TimelineEntry> entries; final bool isPast; }
  class TimelineModel { final List<TimelineDay> days; final List<TripCard> unscheduled; final List<SpotCard> ideas; }
  TimelineModel buildTimeline(List<TripCard> cards, TripZones zones, DateTime nowUtc);
  class TimelineSection extends ConsumerWidget { TimelineSection({required String tripId, required Trip trip, required List<TripCard> cards, required Widget Function(TripCard) buildTile}) }
  ```
  Sort key per card: flight `scheduledDeparture`, parking `entryTime`, rental `pickupTime`, hotel `checkInTime`. Cards of those types lacking that time go to `unscheduled`. All `SpotCard`s go to `ideas` (spots have no date field). Day = `localDate(sortUtc, zone)`; days ascending; entries within a day ascending; a day is past when every entry's card is past.

- [ ] **Step 1:** Implement `buildTimeline` (pure).
- [ ] **Step 2:** Implement `TimelineSection`: upcoming day headers like `Wed, Nov 25 · Today` / `Tomorrow` (compared with today in that entry's zone), then a `No date yet` group, then `Ideas`; past days inside the existing collapsed `Past Items (n)` expansion tile; Add-Item buttons kept. Tiles are the existing `_buildCardItem` output.
- [ ] **Step 3:** In `_buildCardItem`, replace every `toLocal()` time string with `formatZoned(utc, zones.zoneForFlightTime / zoneForCard)` (flight dep/arr, bag-drop deadline, hotel, rental, parking). `zones` comes from `ref.watch(tripZonesProvider(tripId))`; while loading show the device-zone fallback.
- [ ] **Step 4:** Verify on emulator: items appear in time order with correct day headers; a flight at `2026-11-26T07:30Z` from LAX appears under Nov 25 (Review Focus 2) with `11:30 PM PST`; legacy cards stored as `UTC` now show airport-local times; spots-only trip shows `Ideas` only.
- [ ] **Step 5:** Commit `feat(app): chronological timeline grouped by local day`.

---

### Task 6: Reminders section (four states)

**Files:**
- Modify: `app/lib/features/trips/services/notification_calculator.dart`, `app/lib/features/trips/presentation/trip_detail_page.dart`
- Create: `app/lib/features/trips/services/reminder_builder.dart`, `app/lib/features/trips/presentation/widgets/reminders_section.dart`

**Interfaces:**
- Consumes: `NotificationStatus` / `notificationStatusProvider` (Task 3), `TripZones`, `formatZoned`.
- Produces:
  ```dart
  class ReminderSpec { final String kind; final String title; final DateTime triggerUtc; final bool confirmed; final bool isDeadline; }
  // NotificationCalculator: static List<ReminderSpec> specsFor(TripCard card, {bool isDomestic = true});  // unfiltered; same offsets as the calculate* methods
  enum ReminderState { scheduled, passed, timeUnconfirmed, permissionMissing }
  class ReminderItem { final String cardId; final String title; final DateTime triggerUtc; final String zone; final ReminderState state; }
  List<ReminderItem> buildReminders(List<TripCard> cards, DateTime nowUtc, TripZones zones, NotificationStatus status);
  class RemindersSection extends ConsumerWidget { RemindersSection({required String tripId, required List<TripCard> cards, required void Function(String cardId) onOpenCard}) }
  ```
  State rules: not confirmed → `timeUnconfirmed`; confirmed and `status == notificationsDenied` and future → `permissionMissing`; confirmed and trigger < now → `passed`; otherwise `scheduled`. UI: card titled `Reminders`; row = title, zoned time, state chip (`scheduled` → `statusNormal`, `passed` → `dataUnavailable`, `timeUnconfirmed` → `timeUnconfirmed` with the exact copy, tap opens the card edit); when notifications are denied a button `Enable notifications` calls `NotificationService.requestPermissions()`. Empty list → `Nothing to remind yet. Add flights, rentals or hotels with confirmed times.`

- [ ] **Step 1:** Add `specsFor` (reuse the existing offset constants; do not change `calculate*` behavior) and `buildReminders`.
- [ ] **Step 2:** Implement `RemindersSection`, mount below the banner. Remove the old per-flight `Notifications disabled. Tap to fix.` chip in favor of this section.
- [ ] **Step 3:** Verify on emulator: confirmed future flight → `scheduled`; unconfirmed hotel → exact copy and tapping opens its form; past event → `passed`; revoke notification permission → `permissionMissing` and the button re-requests it (Review Focus 4); empty trip shows the empty-state text.
- [ ] **Step 4:** Commit `feat(app): reminders section with four states`.

---

### Task 7: Parking photos and the return-day pin

**Files:**
- Modify: `app/lib/features/trips/services/image_storage_service.dart` (add optional `folder` parameter, default unchanged), `app/lib/features/trips/presentation/cards/parking_form.dart`, `app/lib/data/repositories/card_repository_impl.dart` + `domain/repositories/card_repository.dart` + `providers/card_controller.dart` (`saveParking` returns the saved id, like `saveFlight`), `trip_detail_page.dart`
- Create: `app/lib/features/trips/presentation/widgets/card_image_strip.dart`, `app/lib/features/trips/presentation/widgets/return_day_parking_pin.dart`, `app/lib/features/trips/services/trip_day_rules.dart`

**Interfaces:**
- Consumes: `CardImagesDao.addImage(cardId, relPath)` / `watchImages(cardId)` (existing), `ImageCompressService.compressImage`, `PlaceActions`, `TripZones`.
- Produces:
  ```dart
  Future<String> saveParking(String tripId, ParkingCard card);   // returns card id
  bool isReturnDay(List<FlightCard> flights, TripZones zones, DateTime nowUtc);
  class CardImageStrip extends ConsumerWidget { CardImageStrip({required String? cardId, required List<String> pendingPaths, required VoidCallback onAdd}) }
  class ReturnDayParkingPin extends ConsumerWidget { ReturnDayParkingPin({required ParkingCard parking}) }
  ```
  `isReturnDay` is true when any flight with `direction == 'RETURN'` has `localDate(scheduledArrival, arrival zone)` equal to today in that zone. The pin shows lot name, `Spot <spotNumber>`, landmark, first photo thumbnail (tap opens `CardImageGallery` in a bottom sheet) and `PlaceActions`; it sits under the banner and the parking card still appears in the timeline.

- [ ] **Step 1:** Parking form gets a `Photos` section with an `Add photo` button (camera or gallery → compress → save to folder `card_images`). Existing cards record images immediately; new cards collect paths and call `addImage` after save using the returned id.
- [ ] **Step 2:** Implement `isReturnDay`, the pin widget, and mount it under the banner when `isReturnDay` and a parking card exists.
- [ ] **Step 3:** Verify on emulator: add a parking card with a note and a photo; add a RETURN flight arriving today (via the form) → pin appears with the photo and note; move the arrival to tomorrow → pin disappears; kill/relaunch → photo still there.
- [ ] **Step 4:** Commit `feat(app): parking photos and return-day parking pin`.

---

### Task 8: Checklist on the backend

**Files:**
- Modify: `backend/app/models/common.py`, `backend/app/models/trip.py`, `backend/app/schemas/trip.py`, `backend/app/services/trip_service.py`

**Interfaces:**
- Produces: `class ChecklistItem(BaseModel): id: str (1–64 chars); text: str (1–200 chars); color: Optional[Literal['red','amber','blue']] = None; done: bool = False; updatedAt: datetime`. `TripDocument.checklist`, `TripCreate.checklist`, `TripUpdate.checklist`, `TripResponse.checklist`: `Optional[List[ChecklistItem]] = None`, max 50 items. In `update_trip`: `if trip_in.checklist is not None: trip.checklist = trip_in.checklist` so an empty list **persists** as `[]` (distinct from `None`, which means "never customized").

- [ ] **Step 1:** Implement models/schemas/service change; ensure the Firestore repository serialization includes `checklist` (check `trip_repository.py` uses the model dump).
- [ ] **Step 2:** Verify offline with a throwaway script (no Firestore writes): `TripUpdate(checklist=[])` keeps `[]`; a 201-char text and a 51-item list raise validation errors; `TripResponse` round-trips an item. Delete the script.
- [ ] **Step 3:** Commit `feat(backend): checklist on trips`.

---

### Task 9: Checklist in the app (colored notes)

**Files:**
- Create: `app/lib/domain/entities/checklist_item.dart`, `app/lib/features/trips/providers/checklist_controller.dart`, `app/lib/features/trips/presentation/widgets/checklist_section.dart`
- Modify: `app/lib/domain/entities/trip.dart`, `app/lib/data/remote/dto/trip_dto.dart` (+ `ChecklistItemDto`), `app/lib/data/local/tables.dart` (`TripsTable.checklist` nullable text, JSON), `app/lib/data/local/database.dart` (`schemaVersion => 4`; the existing migration keeps `card_images`), `app/lib/data/repositories/trip_repository_impl.dart` + `domain/repositories/trip_repository.dart`, `trip_detail_page.dart`

**Interfaces:**
- Consumes: backend `checklist` field (Task 8); `SemanticColors.note*`.
- Produces:
  ```dart
  enum ChecklistColor { red, amber, blue }
  @freezed ChecklistItem { String id; String text; ChecklistColor? color; bool done; DateTime updatedAt; }
  // Trip.checklist : List<ChecklistItem>?   (null = never customized)
  List<ChecklistItem> defaultChecklist();   // ID/passport (red), Phone charger (blue), Travel insurance (amber), Call hotel (amber)
  // TripRepository: Future<void> updateChecklist(String tripId, List<ChecklistItem> items);   // sends the full list; [] is sent as []
  class ChecklistSection extends ConsumerWidget { ChecklistSection({required Trip trip}) }
  ```
  Display: `trip.checklist ?? defaultChecklist()`; the first edit (toggle, add, delete, recolor, rename) persists the whole list. Row = checkbox + text + color tag (tap cycles none → red → amber → blue via `note*Base`/`note*Text`) + delete; footer text field `Add item` (trimmed, non-empty, ≤ 200 chars). Placed under the Reminders section. Not included in the Share text.

- [ ] **Step 1:** Entity, DTO, Drift column + `schemaVersion 4`, repository mapping and `updateChecklist`; run `dart run build_runner build --delete-conflicting-outputs`.
- [ ] **Step 2:** `ChecklistSection` + controller; mount it.
- [ ] **Step 3:** Verify on emulator (local backend): defaults appear on a fresh trip; tick, recolor, add `Buy sunscreen`, delete one → kill and relaunch → same state; delete every item → relaunch → stays empty (Review Focus 5); on a second install/cache wipe (clear the app's `triphub.sqlite` via `adb run-as`) the list comes back from the server; Share text has no checklist.
- [ ] **Step 4:** Commit `feat: trip checklist with colored notes`.

---

### Task 10: README showcase and progress docs

**Files:**
- Modify: `README.md`, `ARCHITECTURE.md`, `UI_STRUCTURE.md`, `PLAN.md`
- Create: `docs/PROGRESS.md`, `docs/images/` (emulator screenshots)

**Interfaces:**
- Produces: a README an interviewer can skim in under a minute. **Diagrams (Mermaid) and tables over prose; keep text minimal** (owner preference). `docs/PROGRESS.md` is the single status tracker.

- [ ] **Step 1:** `README.md` top to bottom: title + one-line pitch; screenshot row (timeline, next-up/reminders, weather/FAA, map, checklist; captured from the emulator with `adb exec-out screencap`, saved under `docs/images/`); **feature table** (Feature | What it does | Data source | Status ✅/🚧/⏳); **architecture Mermaid diagram** (app → FastAPI → Firestore, Open-Meteo, FAA, AI model); **AI scan flow Mermaid diagram** (photo → compress → extract → review → save); tech-stack table; cost table (service | tier | cap); run-locally block (≤ 6 lines); link to `docs/PROGRESS.md`. No paragraph longer than two lines.
- [ ] **Step 2:** `docs/PROGRESS.md`: phase table (Phase | Scope | Status | Spec/plan links) covering Phases 1–5, plus a short "Known gaps" table (gap | planned phase) listing: offline editing/sync (4), multi-screenshot merge (4), AI for non-flight cards (4), web demo (3), Play Store (5), international bag-drop (later), real-device reminder check (owner).
- [ ] **Step 3:** Update `ARCHITECTURE.md` (add weather/FAA/airports endpoints, `TripZones`, checklist on Trip, local `card_images` table) and `UI_STRUCTURE.md` (new screens/sections: Settings, Next-up banner, Reminders, Timeline, Checklist, Original tab) as Mermaid + tables; add a "Status" line to `PLAN.md` pointing at `docs/PROGRESS.md`.
- [ ] **Step 4:** Verify: README renders (open a Mermaid preview or `gh`-style check that code fences are valid), every link resolves, every ✅ in the feature table is a feature verified on the emulator in Phases 1–2.
- [ ] **Step 5:** Commit `docs: showcase README and progress tracker`.

---

## Phase 2 done when

All ten tasks are verified. On the emulator, trip "test1" shows a Next-up banner with a live countdown, a four-state Reminders section, a checklist, and a day-grouped timeline in airport-local times; a confirmed check-in reminder fired on the emulator; return day pins the parking card with its photo. `flutter analyze lib` shows no new issues.

Owner device checklist (not automatable): reminders fire on a real Android 14+ phone (grant/deny exact alarms), Call/Uber fallbacks from Phase 1.

Phase 3 (web demo) gets its own plan next.
