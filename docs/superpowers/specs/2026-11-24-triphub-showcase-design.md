# TripHub — Showcase Release Design

Date: 2026-11-24
Status: Draft for approval

## 1. Intent

TripHub is in a "demo works on my phone" state. The next audiences, in order:

1. **Interviewers / recruiters**: ~3 minutes of attention, often won't install an APK, will ask "is that real data?"
2. **Family users**: install the APK and rely on it at the airport.
3. **Play Store users** (later): need policy paperwork + reliability.

Goal of this release: every visible feature is **real** (no mock data), the trip page reads like a **product** (a timeline that tells you what's next), and anyone can **try it in a browser** at `https://triphub.vectorlab.me` without installing anything or creating an account.

## 2. Goals / Non-goals / Anti-goals

**Goals**
- Replace all fakes and placeholders: weather, FAA status, map, navigation/ride buttons, original-image tab.
- Turn the trip detail page into a chronological timeline with a "Next up" banner.
- Add the trip checklist with colored notes from the original proposal.
- Ship a public Flutter web build with a one-tap "Try demo" login and a pre-seeded sample trip.
- Showcase assets: README with GIFs, a 60-second demo recording, the architecture doc linked.

**Non-goals (this release)**
- Offline editing and sync queue (Phase 4, separate design).
- Combining multiple screenshots into one card, single-field undo (Phase 4).
- AI extraction for parking/rental/hotel cards.
- "Where is my plane" / per-flight live status.
- Play Store submission (Phase 5).
- New automated tests (owner preference: verify by running the app).

**Anti-goals (failure even if it "works")**
- Any card showing made-up data. If a source fails, show "unavailable", never a guess, and never "normal" on failure.
- A recruiter hitting a login wall, a blank screen, or a cold-start spinner with no feedback.
- The public demo creating meaningful cost or exposing anyone's real trip data.

## 3. Constraints

- Existing stack stays: Flutter + Riverpod + Drift; FastAPI on Cloud Run; Firestore; Firebase Auth. All writes go through FastAPI. Firestore client access stays locked.
- Near-zero cost: Cloud Run `max-instances=2`, `min-instances=0`; free APIs only; Cloudflare Pages for web.
- The five guardrails in the project plan still apply (time triplet, non-null system fields, field-level source, opId, PII ban and clean logs).
- Flutter 3.44.4 (installed).

## 4. Approaches considered

| | Approach | Trade-off |
|---|---|---|
| **A (chosen)** | Make the demo real, then solid: real data → timeline → web demo → offline/merge → Play Store | Offline editing comes late. Acceptable because offline *viewing* already works from the Drift cache. |
| B | Foundations first (sync + merge, then polish) | Correct engineering order, but the demo shows fake weather for 1–2 more months. |
| C | One flagship feature (where-is-my-plane / email import) | Strong in an interview, but built on visibly unfinished basics. |

The owner picked **A plus a web demo**.

## 5. Design

### Phase 1: Real data and missing pieces

**1.1 Weather (replaces `weather_card.dart` mock)**
- Backend `GET /api/v1/weather?iata=XXX&at=<utcInstant>` → uses `airports.json` lat/lon → Open-Meteo hourly forecast (no key) → returns temp, condition code, precip %, wind for the hour of departure/arrival (airport local time).
- Cache 1h in memory, keyed by (iata, date-hour). 5s connect / 10s total timeout. Gated by `killSwitch.weatherEnabled`.
- Client: shown on a flight item when its departure/arrival is within 7 days and not in the past. Failure → neutral "Weather unavailable" (`dataUnavailable` color).
- Licensing note: Open-Meteo's free tier is for non-commercial use; TripHub is free. Revisit before Play Store (NWS is a US-only fallback).

**1.2 FAA airport status (new)**
- Backend `GET /api/v1/faa/{iata}` → FAA NAS Status XML feed (`nasstatus.faa.gov/api/airport-status-information`), parsed into: ground stops, ground delay programs, arrival/departure delays, closures for that airport.
- Three distinct states: `normal` (fetch + parse succeeded, no events), `events` (list with reason and average delay), `unavailable` (timeout, parse error, non-US airport, stale >15 min). Cache 5 min. Gated by `killSwitch.faaEnabled`.
- Client: shown on flight items on the departure day ±1 in airport local time. Fixed disclaimer: "Airport-level status. Not your specific flight."

**1.3 Map (replaces `_buildMapPlaceholder`)**
- Bundled simplified world-outline SVG asset, projected equirectangular, auto-cropped to the bounding box of the trip's airports plus padding. US-only trips look like a US map, international trips still work.
- Markers: origin, destination, connections. Great-circle line approximated as a curved path. Theme colors (`surfaceVariant` land, `outline` borders, `primary` markers). No map API, no key.

**1.4 Navigation, ride and phone buttons**
- Add `url_launcher`. On hotel, parking, rental and spot addresses: "Navigate" (Google Maps URL with the address query), "Uber", "Lyft" (deep links with web-URL fallback), "Call" where a phone field exists.
- If launching fails, copy to clipboard and show a snackbar.

**1.5 Original image tab (flight cards)**
- Today the compressed image is saved to the app directory, but the path is discarded.
- Add Drift table `card_images(cardId, relPath, createdAt)`. Local only, never synced: images are device-specific by design.
- Flight detail gets two tabs: **Details** | **Original** (swipeable gallery of that card's images). A missing file shows a placeholder: "Image no longer on this device".
- Web: images kept in memory for the session only (see 3.4).

**1.6 Correctness fixes seen in screenshots**
- Trip dates: when the trip's own dates are unset, derive them from the earliest and latest card times. The "Dates not set" text then only shows for truly empty trips.
- Trip list subtitle: show `CLT → LGA · Sep 4–9 · in 12 days` instead of repeating the name.

### Phase 2: Timeline experience

**2.1 Chronological timeline**
- Replace the unordered "Itinerary" list with a timeline grouped by local day. Sort key per card: flight `scheduledDepart`, parking `start`, rental `pickup`, hotel `checkIn`, spot by `date` if set. Spots with no date go to an "Ideas" section at the bottom.
- Each day header shows the date in the relevant local time zone.

**2.2 "Next up" banner**
- At the top of the detail page: the single most relevant upcoming item from the existing `notification_calculator` plus card times. Examples: "Check-in opens in 3h", "Bag drop closes 7:15 PM (in 52 min)" (`deadlineCritical`), "Pick up Hertz car at 2:00 PM". Unconfirmed times show the `timeUnconfirmed` styling.
- Return day: the parking card is pinned under the banner, with its spot photo or notes visible.

**2.3 Trip checklist and colored notes**
- Trip-level checklist: default items (ID/passport, chargers, travel insurance, call hotel) that can be edited, added to, checked off and deleted. Each item has a color tag (red/amber/blue, using the existing `noteRed/Amber/Blue` tokens).
- Stored as a `checklist` array on the Trip document (`{id, text, color, done, updatedAt}`). Goes through the existing PATCH with opId. Excluded from share text.

**2.4 Reminders verified on device**
- Confirm the 6 reminder types actually fire on a real Android phone (exact-alarm permission on Android 14+). The reminders section shows the four states (scheduled, passed, time unconfirmed, permission missing).

### Phase 3: Public web demo

**3.1 "Try demo" login**
- Firebase **Anonymous Auth**: each visitor gets their own private sandbox, not a shared account, so visitors can edit freely and never see each other's changes.
- On first sign-in for an anonymous uid, the backend copies a canonical **demo trip** (realistic: CLT→SFO outbound and return, airport parking with spot note, Hertz rental, 2 hotels, 3 spots, checklist) into that uid, with dates shifted so departure is always ~3 days from now. Weather, the Next-up banner and countdowns are then always live.
- Demo uids: AI scan limited to 3/day per uid **and** a global demo cap of 50 AI calls/day (stored in a Firestore counter). Over the cap, show "Demo AI limit reached today, try the manual form." A few sample boarding-pass images are offered in-app ("Try with a sample ticket") so visitors don't need their own.
- Demo docs get `expireAt = now + 7d`; a Firestore TTL policy deletes them.
- The login page shows "Try demo (no sign-up)" as the primary button on web, and secondary on Android.

**3.2 Web build compatibility**
- Remove direct `dart:io` use behind small platform-split helpers (`if (dart.library.io)` conditional imports) in: `env.dart`, `database.dart`, `extraction_provider.dart`, `image_compress_service.dart`, `image_storage_service.dart`, `notification_service.dart`.
- Drift on web: switch to `drift_flutter`'s `driftDatabase()` with the web options (ships `sqlite3.wasm` + `drift_worker.js` in `web/`).
- Notifications on web: no-op service. The reminders section still shows computed times plus "Reminders are sent on the Android app."
- Image picking on web: `image_picker` web file input; compression works on bytes via the `image` package.

**3.3 Backend for web**
- Add `CORSMiddleware` allowing `https://triphub.vectorlab.me` and `http://localhost:*` (dev).
- App Check on web: reCAPTCHA v3 provider (free), kept in today's "verify if present" mode.

**3.4 Hosting**
- `flutter build web --release` → Cloudflare Pages project `triphub`, custom domain `triphub.vectorlab.me`, **public** (no Cloudflare Access: recruiters must reach it).
- Deployed by a GitHub Actions workflow on push to `main` (free) using `cloudflare/wrangler-action`.
- Cold start: the web app calls `/healthz` on load and shows a "Waking up server…" message in the skeleton instead of a bare spinner.

**3.5 Showcase assets**
- README top section: one-line pitch, "Try it live" link, 3–4 GIFs (scan → preview → timeline; next-up banner; FAA/weather; share), tech stack, link to `ARCHITECTURE.md`.
- 60-second screen recording following the existing demo script (recorded by owner).

### Phase 4–5 (outline only; separate designs later)
- **Phase 4, family reliability:** offline edits via outbox queue and opId replay, `updatedSince` incremental pull, offline banner; multi-screenshot merge with user-edit locking; AI for hotel/rental/parking.
- **Phase 5, Play Store:** privacy policy page (can live on `vectorlab.me`), data safety form, closed test (12 testers × 14 days; family counts), release signing.

## 6. Manual steps the owner must do
- Firebase console: enable Anonymous sign-in; add `triphub.vectorlab.me` to Auth authorized domains; register a Web app (gives web Firebase config); create reCAPTCHA v3 key for App Check web.
- Firestore: create TTL policy on field `expireAt` for the demo collections.
- Cloudflare: create Pages project, add custom domain, create API token → GitHub secret.
- Record the demo video and GIFs.

## 7. Cost review
- Open-Meteo, FAA feed, Cloudflare Pages, GitHub Actions, Anonymous Auth: free.
- Main new cost risk is public demo AI calls → capped at 50/day globally (well under $0.10/day at Flash-Lite prices), plus the existing kill switch and `max-instances=2`.
- Firestore: demo seeding is ~15 writes per visitor; the free tier allows 20k/day.

## 8. Left to the builder
- Exact SVG source and projection math for the map.
- Weather condition-code → icon mapping.
- Timeline visual details within the Aviation Navy theme tokens.
- Demo trip content specifics (realistic but fictional: no real confirmation codes or names).

## 9. Calls made by Claude (owner please check)
1. Demo = per-visitor anonymous sandbox (not a shared read-only account), so visitors can try AI scanning safely.
2. Demo trip dates auto-shift to "3 days from now" so live features always show.
3. Map = cropped world outline (handles international trips) instead of a US-only map.
4. Card images stay device-local and unsynced. On web, images last for the session only.
5. Checklist lives on the Trip document rather than as a new card type.
6. Web is public on `triphub.vectorlab.me` (no Cloudflare Access).
