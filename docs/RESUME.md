# TripHub — Resume Guide

_Updated 2026-11-30. Phases 1–3 are done. **Next: UI redesign.** Phases 4 and 5 are on hold (owner decision); see [PROGRESS.md](PROGRESS.md)._

| Item | State |
|---|---|
| Live demo | https://triphub.vectorlab.me (Pages project `triphub`, host `triphub-rvk.pages.dev`; `triphub.pages.dev` is **not** ours) |
| Web deploy | `.github/workflows/deploy-web.yml` on push to `main` |
| Backend deploy | `.github/workflows/deploy-backend.yml` on push to `main` touching `backend/**` (keyless). By hand: `cd backend ; gcloud run deploy triphub-backend --source . --project <id> --region us-east1 --min-instances=0 --max-instances=2` (keeps the existing env) |
| APK | GitHub Releases (`gh release list`) |
| Health check | `/health` (Cloud Run reserves `/healthz`) |
| Plans | [phase 1](superpowers/plans/2026-11-24-phase1-real-data.md) · [phase 2](superpowers/plans/2026-11-24-phase2-timeline.md) · [phase 3](superpowers/plans/2026-11-28-phase3-web-demo.md) |
| Local web run | [SETUP.md](SETUP.md), "Web demo" |

## Rulings to carry forward

| Ruling | Why |
|---|---|
| No automated tests; verify on emulator / browser + `flutter analyze lib` | owner rule |
| Times shown and typed in the place's own zone; reminders only when confirmed | reliability |
| Checklist `null` = defaults, `[]` = intentionally empty | data model |
| Demo departs tomorrow; demo AI quota never refunded; 200 sandboxes/day | owner choice, cost |
| No COOP/COEP headers on web | they break Google's sign-in popup |
| Working repo is the public ycheng22/Trip-Hub (fresh history, noreply commit email) | owner choice |
| No email/password sign-in: Google and anonymous demo only | open sign-up could drain the AI quota |
| 200 AI calls/day for everyone together | cost ceiling |

## Environment cheat-sheet

```text
Backend   : cd backend ; venv/Scripts/uvicorn.exe app.main:app --host 0.0.0.0 --port 8000
            (use backend/venv, NOT backend/.venv — .venv lacks firebase_admin)
App       : cd app ; flutter run -d emulator-5554 --dart-define=API_URL=http://10.0.2.2:8000
Codegen   : cd app ; dart run build_runner build --delete-conflicting-outputs
Analyze   : cd app ; flutter analyze lib   (3 old unused-import warnings are pre-existing)
ADB       : %LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe   (set MSYS_NO_PATHCONV=1 in Git Bash)
Emulator  : emulator-5554, API 37, timezone America/New_York, region US (°F default)
Login     : already signed in on the emulator (Google)
```

**UI automation tip:** dump the UI with `adb shell uiautomator dump /sdcard/ui.xml`, parse it with `xml.etree` (match `text` **or** `content-desc`, the first attribute is often empty), tap the node centre. Dialog buttons: tap the *button*, not the dialog title. Typing via `adb shell input text` can drop the first character in a focused field — re-check before saving.

## Gotchas learned

| Gotcha | Detail |
|---|---|
| A bare `cat >> file` waits for stdin and hangs the shell | Always use a heredoc |
| Scripted Firestore **deletes/edits** were blocked by the permission classifier | Create/delete test data through the app UI; if blocked, stop and ask |
| `flutter pub add` once left stale imports: relative imports with too many `../` break compilation | Fixed in commit `0ed7f93` |
| Hero/list show dates derived from cards; "Past Trip" appears when the latest event is past | `trip_summary.dart` |
| Android photo picker opens expanded sometimes; select the thumbnail then **Done** | Used for the scan test (`/sdcard/Pictures/ticket.jpg` on the emulator) |

## Key code map

| Area | Files |
|---|---|
| Time zones | `app/lib/core/time/zoned_time.dart`, `features/trips/services/trip_zones.dart`, `zoned_time_box.dart` |
| Forms | `features/trips/presentation/cards/{flight,hotel,car_rental,parking,spot}_form.dart`, `widgets/time_confirm_switch.dart` |
| Reminders | `features/trips/services/notification_{calculator,service}.dart`, `providers/notification_provider.dart` |
| Detail page (1100+ lines) | `features/trips/presentation/trip_detail_page.dart` |
| External data | backend `routes_external.py`, `weather_service.py`, `faa_service.py`; app `external_data_api.dart`, `widgets/{weather_card,faa_status_strip,route_map,place_actions}.dart` |
| Local DB | `data/local/{tables,database}.dart` (Drift schema v3; `card_images` is local-only and never dropped) |
| Settings | `core/settings/app_settings.dart`, `features/settings/presentation/settings_page.dart` |

## Next steps after Task 3

Tasks 4 → 10 per the plan. Task 10 must follow the owner's docs preference (README with screenshots, feature table, Mermaid architecture + AI-flow diagrams, cost table; `docs/PROGRESS.md` tracker; refresh `ARCHITECTURE.md` / `UI_STRUCTURE.md`). After the plan: whole-branch self-review, then ask before merging (owner said "merge to main directly" for Phase 1; confirm for Phase 2), then **Phase 3 — public web demo** (needs its own plan; owner manual steps are in the spec §6: Firebase anonymous auth + web app + authorized domain, Firestore TTL, Cloudflare Pages + token).

## Owner-only checklist (cannot be automated)

- Reminders on a real Android 14+ phone (grant/deny exact alarms)
- Call button and Uber browser-fallback on a real phone
- Firebase/Cloudflare console steps for Phase 3 (spec §6)

## Memory (Claude Code)

`~/.claude/projects/d--Github-Clones-TripHub/memory/` holds `feedback_docs_style.md` (README: diagrams + tables, little text) and `triphub-showcase-goal.md` (audiences, phases).
