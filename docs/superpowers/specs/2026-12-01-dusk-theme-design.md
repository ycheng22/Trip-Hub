# TripHub "Dusk" theme: design

Approved by the owner on 2026-12-01 from the round 2 mockups.

| | |
|---|---|
| **Intent** | Look like a real product in a recruiter's 3-minute visit, and read easily for family on a phone |
| **Goals** | New color theme, font, icons and element style on every screen; web first, then Android with the same code |
| **Non-goals** | Layout changes, new features, dark theme, date pickers, the two flight bugs (fixed separately) |
| **Would be a failure** | Blurry or small text; a moved section; invented data; a lost rule from the list below |
| **Constraints** | Free only; fonts and icons bundled; no new package; verified by running, not by automated tests |

## Must survive

| Rule |
|---|
| Failed lookups say "unavailable", never "normal" |
| "Airport-level status. Not your specific flight." stays |
| Times in the place's own zone; unconfirmed times are marked |
| Demo banner, amber AI fields, confirm-before-delete dialogs, server wake notice |
| Section order on the trip page; 560 px centered column on wide screens |

## Approaches

| Way | Trade-off | |
|---|---|---|
| Theme files hold every color, text and button style; screens use them | Touches many files once | **Chosen** |
| Restyle screen by screen | Colors stay scattered, Android and web can drift | No |
| Ready-made theme package | Can't match this look, new dependency | No |

## Decided

**Color**

| Role | Value |
|---|---|
| Deep: main buttons, headings, add button, "Tomorrow" | `#1F4468` |
| Slate: icons, links, focused field | `#2C5580` |
| Sky: desktop backdrop (to `#DCE8F2`), map water, timeline line | `#B9D0E4` |
| Mist: demo banner, soft tags | `#E6EFF6` |
| Check: checkboxes, switches, "no delays" | `#2A7370` |
| Ground / card / card border / divider | `#F0F4F8` / white / `#D3DEE9` / `#E9EFF5` |
| Text / muted text / field border | `#14202B` / `#3F4C5A` / `#B9C9D9` |
| Deadline | `#9E1F18` on `#FBE7E5`, dot `#C2362C` |
| Countdown | `#A63F24` on `#FCE9E2`, border `#F3CDBD` |
| AI field | `#FEF7E6`, border `#E6C583`, text `#6F4800` |
| Success tag | `#1F5E5B` on `#DCEEED` |
| Checklist red / amber / teal / none | `#85261B` on `#FBE9E6` / `#6F4800` on `#FDF0D3` / `#0C4C53` on `#E0EDEE` / `#14202B` on `#F5F7F6` |

| Item | Icon on circle |
|---|---|
| Flight / hotel / car | `#2C5580` on `#E6EFF6` / `#64478A` on `#EFE9F5` / `#17616A` on `#E0EFF0` |
| Parking / place | `#7E4B00` on `#FBEFDC` / `#97364F` on `#F9E6EB` |

**Sky** (hand-drawn airplane, no license)

| Where | Gradient, top to bottom |
|---|---|
| Trip hero | `#142C49` 0, `#1F4468` 40, `#46618E` 66, `#8E7A9B` 86, `#E0A38E` 100 |
| Trip card | `#142C49` 0, `#1F4468` 48, `#46618E` 82, `#8E7A9B` 100; past trips get a white card |
| Login, full window | `#11263F` 0, `#183655` 26, `#2C5580` 54, `#50618F` 74, `#8E7A9B` 89, `#E0A38E` 100 |

**Type:** IBM Plex Sans 400/500/600/700, main text 16, small 14–15, no letter spacing on body text.

**Elements**

| Element | Style |
|---|---|
| Card | radius 18, border, no shadow |
| Button | Deep fill, radius 14, 50 high; action row radius 12, 44 high |
| Place actions | Navigate filled, Uber and Lyft outlined, Call icon only |
| Field | white, border, radius 12, label above, no icon inside |
| Segmented control | soft track, white selected pill, no emoji |
| Checklist row | tinted, radius 12, at least 48 high |
| Timeline | thin Sky line between cards of a day |
| Wording | sentence case, commas instead of middle dots |

## Left to the builder

Icon drawing source (Lucide, ISC, subset into one small font), helper widget names, exact paddings, splash and app icons in the same colors.
