# Dusk theme implementation plan

> **For agentic workers:** execute inline (superpowers:executing-plans). The owner wants no subagents and no automated tests: every task is checked with `flutter analyze lib` and in a browser.

**Goal:** restyle every screen to the approved Dusk look without moving or changing what it does.

**Architecture:** tokens live in `app/lib/core/theme`; small shared widgets in `app/lib/core/widgets`; screens only use those. Providers, services and data code are untouched.

**Tech stack:** Flutter 3.44.4, existing packages minus `google_fonts`.

**Spec:** [2026-12-01-dusk-theme-design.md](../specs/2026-12-01-dusk-theme-design.md)

## Global constraints

- No new package; fonts and icons are assets.
- `flutter analyze lib`: no errors or warnings, at most the 21 known infos.
- No `Colors.<hue>` and no `Color(0x…)` outside `core/theme` (the sky painter counts as theme).
- No push or deploy without the owner's OK.

## Review focus

| Condition | Expected |
|---|---|
| Very long trip name on a 360 px phone | Title readable, no overflow stripes, airplane not under text |
| Trip with no dates, no route, or in the past | Hero and list card still readable, "Past trip" tag |
| Deadline or unconfirmed time in Next up | Red style / amber warning kept |
| Server asleep or failed sign-in on the dark login sky | Notice, spinner and Retry readable |
| Text scale 1.3 and 320 px width | Buttons and tags wrap instead of overflowing |

## Tasks

| # | Deliverable | Files | Check |
|---|---|---|---|
| 1 | Tokens, type, theme, fonts, icons | `pubspec.yaml`, `assets/fonts/*`, `core/theme/{app_colors,app_spacing,app_typography,semantic_colors,app_theme,app_icons,item_kind}.dart` | app builds, text is Plex |
| 2 | Shared widgets: `DuskSky`, `ItemIcon`, `TagPill`, `SegmentedToggle<T>`, `LabeledField` | `core/widgets/*`, `core/widgets/app_frame.dart`, `app.dart` (login fills the window) | used by tasks 3–6 |
| 3 | Login, settings, demo banner, wake notice, sample ticket | `features/auth`, `features/settings`, `features/demo` | 390 / 768 / 1440 |
| 4 | My trips, trip form | `trip_list_page`, `trip_form_page`, `trip_route_page` | 390 / 1440 |
| 5 | Trip page and its sections | `trip_detail_page`, `presentation/widgets/*` | 390 / 768 / 1440 against the mockups |
| 6 | Card forms | `presentation/cards/*`, `services/zoned_time_box.dart` (label text only) | open each form, one sample scan |
| 7 | Web splash, theme color, icons | `web/index.html`, `web/manifest.json`, `web/icons/*`, `web/favicon.png` | reload |
| 8 | Full check | — | analyze, color grep, review-focus table, console clean |

Interfaces later tasks rely on:

```dart
enum ItemKind { flight, hotel, car, parking, place }   // icon, color, tint; ItemKind.of(TripCard)
class ItemIcon { ItemIcon(ItemKind kind, {double size}) }
class TagPill { TagPill(String text, {required Color color, required Color background, IconData? icon}) }
class DuskSky { DuskSky({required SkyScene scene, Widget? child}) }   // SkyScene.hero, .card, .login
class SegmentedToggle<T> { segments: List<(T, String, IconData?)>, selected, onChanged }
class LabeledField { LabeledField(String label, {required Widget child}) }
```

After the owner is happy with web: ask before the push, then Android, then screenshots, GIFs, video and docs.
