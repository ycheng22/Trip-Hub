# TripHub — Progress

_Updated 2026-11-25 · resume details: [RESUME.md](RESUME.md)_

## Phases

| Phase | Scope | Status | Links |
|---|---|:---:|---|
| 0 | Skeleton, login, trips, 5 card types, AI flight scan, theme, security guardrails | ✅ | `PLAN.md` |
| 1 | Real data: weather, FAA, map, navigate/ride/call, Original-image tab, derived trip dates, °F/°C, airport-local flight times | ✅ merged | [plan](superpowers/plans/2026-11-24-phase1-real-data.md) |
| 2 | Timeline, Next up, reminders that fire, checklist, parking pin, zone-correct times | ✅ merged | [plan](superpowers/plans/2026-11-24-phase2-timeline.md) |
| 3 | Public web demo (`triphub.vectorlab.me`, "Try demo", seeded sample trip) | ✅ live at [triphub.vectorlab.me](https://triphub.vectorlab.me) | [plan](superpowers/plans/2026-11-28-phase3-web-demo.md) |
| UI | UI redesign | 🔜 next | – |
| 4 | Offline editing + sync, multi-screenshot merge, AI for hotel/rental/parking | ⏸ later phase (on hold) | spec outline |
| 5 | Play Store: privacy policy, data-safety form, release signing, closed test | ⏸ later phase (on hold) | spec outline |

## Phase 2 tasks

| # | Task | Status |
|---|---|:---:|
| 1 | `TripZones` + zoned time helpers | ✅ |
| 2 | Zone-correct entry + "These times are correct" in all forms | ✅ |
| 3 | Reminders actually schedule (id bug fixed, exact alarms optional) | ✅ |
| 4 | Next-up banner | ✅ |
| 5 | Chronological timeline | ✅ |
| 6 | Reminders section (4 states) | ✅ |
| 7 | Parking photos + return-day pin | ✅ |
| 8 | Checklist backend | ✅ |
| 9 | Checklist in app | ✅ |
| 10 | README + progress docs | ✅ |

## Phase 3 tasks

| # | Task | Status |
|---|---|:---:|
| 1 | CORS + demo identity | ✅ |
| 2 | Per-visitor sandbox, expiry, AI caps | ✅ |
| 3 | Web build | ✅ |
| 4 | App Check on web | ✅ code, left off (owner choice: no reCAPTCHA) |
| 5 | Deep links, wide-screen frame | ✅ |
| 6 | Try-demo flow | ✅ |
| 7 | Sample tickets | ✅ |
| 8 | GitHub Actions → Cloudflare Pages | ✅ |
| + | Backend deploy workflow (Workload Identity) | ✅ |
| 9 | GIFs, README | ✅ (no share GIF: native share sheet) |
| + | Browser Back on forms; spot and shuttle saves; failed saves keep the form | ✅ |

## Known gaps

| Gap | Planned |
|---|---|
| Edits need a connection (offline *viewing* works) | Phase 4 |
| Several screenshots can't yet be merged into one card | Phase 4 |
| AI scan covers flights only | Phase 4 |
| Web photos last until reload; no reminders on web | by design |
| Bag-drop uses the 45 min domestic rule for every flight | later |
| Local cache only drops and refills; deleted-elsewhere cards linger | Phase 4 |
| Photo links live in the device database (wiping app data loses them) | by design |
| Reminders and Call/Uber fallbacks checked on an emulator only | owner device check |

## Owner checklist

- [ ] Reminders on a real Android 14+ phone (grant and deny exact alarms)
- [ ] Call button and Uber browser fallback on a real phone
- [x] Phase 3 console steps (Firebase, Firestore TTL, Cloudflare)
- [ ] Google sign-in and Share on the live site
- [x] 60 s demo video ([triphub.vectorlab.me/demo.mp4](https://triphub.vectorlab.me/demo.mp4))
