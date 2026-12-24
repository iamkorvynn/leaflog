# LeafLog — Design Specification

> Flutter plant-care app. **Starts empty, no demo/seed data. Animations everywhere.
> Phosphor icons only. Material 3 / Untitled UI structure.**
> Design workflow only — no app build in this document. Date: 2026-12-24.
> Reference, never copy: patterns below are abstracted from public sources; no
> screen, copy, illustration, or layout is reproduced from any reference app.

## 1. Reference study (Mobbin / Refero + public material)

### Access status (verified via public web, 2026-12-24)
- **Mobbin:** free plan is limited — no flows, no animations, no search, no MCP;
  those need Pro. So full plant-care *flows* could not be studied directly
  without a paid/login account; public category pages + secondary public
  breakdowns were used instead.
  Sources: https://better-design.com/blog/mobbin ·
  https://www.mobileappdesign.io/blog/mobbin-pricing ·
  https://mobbin.com/explore/mobile/screens/custom-app-design
- **Refero:** a public plant-adjacent style page was readable without login
  ("How Many Plants" — cream/ivory, yellow-olive structure, deep teal, editorial
  field-guide feel). Used only as palette/mood reference, not copied.
  Source: https://refero.design/styles/449a0f8e-e839-4e94-b7fc-682e97574e70
- Public plant-care flow breakdowns used to fill the gap:
  - Planta showcase (onboarding quiz, add-first-plant, home dashboard with
    today's tasks, progress/health logging, diagnose hub, themed loading):
    https://screensdesign.com/showcase/planta-plant-garden-care
  - Planta design critique (9-step onboarding, skip option, home greeting +
    today's-task feedback, progress indicators, actionable history; warnings:
    radio buttons for multi-select, auto-scrolling home cards, overloaded "+"
    button, vague reminders): https://ixd.prattsi.org/2025/09/design-critique-planta-ios-app/
  - Greg / plant-care design comparison (personalised watering schedules,
    card-based layout, clear hierarchy; warning: light-green/thin type contrast
    risk, missing empty-state design): https://www.saashub.com/compare-greg-vs-plant-care-app-design
  - Generic plant-care template structure (My Plants home + today's-tasks strip
    + 2-col grid, detail hero + health ring + care stats + watering history,
    Today checklist grouped by action, Rooms by space):
    https://sleek.design/templates/plant-care-app
  - Empty/loading/error states are first-class patterns, not afterthoughts:
    https://appinstitute.com/app-ui-design-inspiration/

### Patterns adopted (abstracted) / rejected
| Area | Adopt | Reject / avoid |
|---|---|---|
| Onboarding | ≤3 benefit screens, Skip always visible, permission priming before any system prompt, ends at "add your first plant" | 9–21 step quiz, paywall before value, radio buttons for multi-select (use chips/checkboxes) |
| Home | Greeting + today's-task summary first, one obvious primary action, task strip above collection | Auto-scrolling carousels, overloaded "+" grouping unrelated actions |
| Detail | Large photo hero, health ring, water/light/temp/humidity stat tiles, care schedule, filterable history log | Wall of undifferentiated info; CTA placement inconsistent with rest of app |
| Empty states | Designed for every list (plants, tasks, history, search): illustration + one-line why + single CTA | Blank screens / demo plants to fill space (explicitly banned) |
| Reminders | Specific: plant + action + due state | Vague "water your plants" |
| Feedback | Confirm schedule changes after manual edits; progress % encourages completion | Silent state changes |

## 2. Palette (Coolors-style lock) + type

Coolors is a 5-colour generator with lock/shuffle, contrast check, HEX export
(https://levelm.uz/en/blog/coolors-for-business/). Palette locked in that
5-swatch spirit, hex values cross-checked against published sage/earthy
palettes: Sage Garden `#344E41 #588157 #9CAF88 #DAD7CD #F5F3EC`
(https://convertico.com/color-palettes/sage-green/) and sage+cream+terracotta
pairings `#A3B18A / #F5EFE0 / #C97B5C` (https://hueblender.com/blog/sage-green-color-palette).

### Locked palette (exact hex)
| Token | Hex | Role |
|---|---|---|
| `primary` Deep Olive | `#344E41` | Primary buttons, headings, nav selected |
| `primaryContainer` Sage Mist | `#DAD7CD` | Selected chips, tonal cards |
| `secondary` Garden Green | `#588157` | Large icons, charts, progress (not small text) |
| `tertiary` Terracotta | `#C97B5C` | Decorative accent, FAB highlight, badges (not small text) |
| `error` Clay Red | `#9C4221` | Overdue / destructive text & icons |
| `surface` Cream | `#F5F3EC` | App background (60%) |
| `surfaceContainer` Warm Cream | `#F5EFE0` | Cards / sheets |
| `sage` Soft Sage | `#9CAF88` | Illustration fills, chart series 2, duotone icon fill |
| `onSurface` Ink | `#1F2A22` | Body text |
| `onPrimary` | `#FFFFFF` | Text on primary |

Dark theme: surface `#14201A`, surfaceContainer `#1F2A22`, primary `#9CAF88`,
onPrimary `#14201A`, tertiary `#C97B5C`, onSurface `#F5F3EC` (derive tonal
variants in Flutter `ColorScheme`, do not invent new hues).

### Contrast (computed WCAG ratios, 2026-12-24)
- `#344E41` on `#F5F3EC` = **8.18:1** ✓ · `#FFFFFF` on `#344E41` = **9.08:1** ✓
- `#1F2A22` on `#F5F3EC` = **13.39:1** ✓ · `#344E41` on `#DAD7CD` = **6.31:1** ✓
- `#9C4221` on `#F5F3EC` = **5.88:1** ✓
- `#588157` on cream = 4.03:1 and `#C97B5C` on white = 3.25:1 → **large text /
  icons / fills only, never body text** (this directly avoids the light-green
  contrast failure noted in the Greg comparison above).

60-30-10: 60% cream surface, 30% olive/sage structure, 10% terracotta accent.

### Type (Fontshare evaluated, Google Fonts locked)
- **Display/headlines: Fraunces** (soft serif, warm/field-guide feel) —
  SIL OFL 1.1, commercial use yes.
- **Body/UI: DM Sans** (geometric sans, Refero style page also suggests DM Sans
  as substitute for its geometric sans) — SIL OFL 1.1, commercial use yes.
  Licence sources: https://fontier.ai/free-fonts-for-commercial-use ·
  https://www.shapeslondon.com/licenses · https://typetested.com/guides/google-fonts-licensing-rfn/
- **Why not a Fontshare Closed-Source face:** Fontshare splits Open Source
  (SIL OFL) vs Closed Source (ITF Free Font License). FFL allows commercial
  app use but forbids modifying/redistributing font files or handing them to
  third parties — a friction point for a public GitHub Flutter repo where font
  files would be committed. OFL faces avoid that. Sources:
  https://www.fontshare.com/licenses/fs-1-1 ·
  https://gearsifted.com/free-font-licenses-google-fonts-fontshare-2026/
- Flutter: bundle TTFs in `assets/fonts/` (offline, no runtime fetch) + ship
  OFL licence text; or `google_fonts` package with the same families.
- Scale (Material 3 type ramp): Display L 40/44 Fraunces 600 · Headline M
  28/34 Fraunces 600 · Title L 20/26 DM Sans 700 · Title M 16/22 DM Sans 600 ·
  Body L 16/24 · Body M 14/20 · Label L 14/20 DM Sans 600 · Label S 11/14
  DM Sans 600, +0.5 tracking, uppercase for eyebrows only.

## 3. Component structure — Material 3 × Untitled UI mapping

Material 3 components: https://m3.material.io/components ·
Flutter: https://docs.flutter.dev/ui/widgets/material (`useMaterial3: true`,
`NavigationBar` not legacy `BottomNavigationBar`, `Card.filled/outlined`,
floating `SnackBar`). Untitled UI base/application components (buttons, inputs,
badges, featured icons, progress, card headers, empty states):
https://www.untitledui.com/react/components — used as *structure* reference
(variant/size naming, featured-icon pattern), not copied assets/code.

| LeafLog component | Material 3 | Untitled UI pattern | Spec |
|---|---|---|---|
| Bottom nav (Home, Plants, Today, Profile) | `NavigationBar` + `NavigationDestination` | Sidebar nav → mobile tab bar | Phosphor regular → fill on selected, pill indicator `primaryContainer`, badge = due count |
| Primary CTA | `FilledButton` | Buttons/Primary/lg | 52dp, radius 16, `#344E41`/`#FFFFFF`, Phosphor icon optional |
| Secondary / ghost | `FilledButton.tonal` / `OutlinedButton` / `TextButton` | Secondary / Tertiary | Radius 16, 48dp min touch target |
| Add plant | `FloatingActionButton.extended` | — | Terracotta container, Phosphor `plus`, label "Add plant", single action only |
| Plant card | `Card.filled` | Card + card header | Radius 20, photo 4:3, name, room chip, next-water countdown, health ring |
| Task row | `ListTile` in `Card.outlined` | Activity feed row | Thumbnail, action, due state, circular check (animated) |
| Inputs | `TextField` outlined | Inputs (label + hint + error) | Radius 14, label always visible, error in `#9C4221` + icon |
| Choice (light, room, frequency) | `FilterChip` / `ChoiceChip` | Checkbox/radio cards | Multi-select = chips with check; never radio for multi |
| Stat tile | `Card.filled` | Featured icon + metric | Duotone Phosphor icon in sage circle, animated counter |
| Progress | `LinearProgressIndicator` / custom ring | Progress bar/circle | Animated value, sage→garden gradient |
| Sheets/dialogs | Modal bottom sheet / `AlertDialog` | Drawer / Modal | Radius 28 top, drag handle, staggered content |
| Feedback | Floating `SnackBar`, `Badge` | Toast / Badge | Undo action on log/delete |
| Empty state | Custom | Empty State pattern | Illustration, headline, 1-line, 1 CTA (see §5) |
| Search | `SearchBar` | Input with leading icon | Filters user's own plants only; empty-result state designed |

Spacing: 4dp grid; screen padding 20; card gap 16; section gap 28.
Radius: chips full, inputs 14, buttons 16, cards 20, sheets 28.
Elevation: tonal (surface tint), no heavy shadows.

## 4. Screens (screen-by-screen spec)

1. **Splash** — cream, animated leaf mark (Lottie/Rive, §5), wordmark Fraunces.
2. **Onboarding (3)** — (a) "Care that remembers for you" (b) "Water, light,
   feed — on schedule" (c) "Start with one plant". Illustration each, page dots
   (animated width), Skip top-right, Continue primary. No account, no paywall.
3. **Home (empty)** — greeting, "No plants yet" empty state, Add-plant CTA.
   *This is the true first-run home; no demo plants ever.*
4. **Home (populated, user data only)** — greeting + today's summary card
   (animated counters: due today / done), today's task strip, My Plants
   2-col grid, rooms row.
5. **Plants list** — search, room filter chips, list/grid toggle, sort;
   empty + no-results states.
6. **Add / edit plant** — photo (camera/gallery, optional), name, species
   (free text), room, light level chips, watering interval stepper, last-watered
   date picker, notes. Inline validation, Save primary.
7. **Plant detail** — photo hero (Hero transition), health ring (animated),
   stat tiles (water/light/temp/humidity as user-entered), next-care schedule,
   Log care actions (Watered / Fed / Misted / Repotted), filterable history.
8. **Today** — checklist grouped by action (Water / Feed / Mist), progress
   ring + %, swipe/ tap to complete with undo; all-done celebratory state.
9. **History / stats** — weekly care bar chart (animated bars), streak counter,
   totals; empty state until first log.
10. **Profile / settings** — theme (system/light/dark), notifications toggle
    (permission primed), data export/clear, about + licences screen
    (Phosphor MIT, OFL fonts, illustration licences).

## 5. Assets + licences (recoloured to palette)

- **Icons — Phosphor only.** MIT licence, commercial use, keep licence notice;
  six weights (thin/light/regular/bold/fill/duotone), Flutter package exists.
  Use: regular default, fill = selected/completed, duotone = stat tiles
  (sage fill `#9CAF88` + olive stroke `#344E41`). Core set: `leaf`, `plant`,
  `drop`, `sun`, `thermometer`, `cloud-rain`, `spray-bottle` (verify exact
  glyph names in package at build time), `calendar-check`, `plus`, `house`,
  `magnifying-glass`, `bell`, `camera`, `check-circle`, `clock`, `warning`.
  Sources: https://better-design.com/blog/phosphor-icons ·
  https://tailkits.com/tools/phosphor-icons/
- **Illustrations — unDraw (primary).** Own licence: commercial + personal,
  no attribution, modify/recolour allowed; no pack redistribution, no competing
  service, no AI training. Colour-picker recolour accent → `#588157` before
  download (SVG). Candidates to fetch by search term at build time (verify
  exact titles on site): "gardening", "watering plants", "indoor plants",
  "empty / no data", "calendar / schedule", "notification". One verified
  candidate: Gardening (unDraw collection) —
  https://openiconlibrary.com/packs/undraw-svg-collection/gardening-50962f
  Licence sources: https://www.inspireca.design/blog/best-free-illustration-websites-for-designers ·
  https://lucky.graphics/learn/free-asset-license-comparison-table-2026/
- **Illustrations — ManyPixels (fallback, one style only: Playstroke).**
  Own licence: commercial + personal, no attribution, modify allowed; no pack
  redistribution / competing service / integrations. Five styles exist
  (Playstroke, Birdview, Chromablue, Colossalflat, Azureline) — pick one,
  never mix. Recolour SVG fills to palette in editor.
  Sources: https://www.inspireca.design/blog/best-free-illustration-websites-for-designers ·
  https://designinja.tools/tools/manypixels-illustrations/
- **Motion — Lottie (primary).** Free public animations under Lottie Simple
  License: copy/modify/distribute incl. commercial, credit encouraged not
  required. Candidates by search term: "plant growing", "water drop",
  "leaf check / success", "empty box plant". Recolour JSON fills to
  `#588157/#9CAF88/#C97B5C`. Note plan caveat: creating/hosting via
  LottieFiles services has separate plan terms — use library files under the
  Simple License and record each file's licence at download.
  Source: https://www.inspireca.design/blog/best-free-animation-resources-for-ui-designers
- **Motion — Rive (optional, interactive only).** Runtimes MIT, no runtime
  fees; free editor exports carry a Rive splash screen; Community files are
  CC BY (attribution required). Only use if a state-machine interaction
  (e.g. watering-can tap) justifies it, and budget for splash/attribution.
  Sources: https://www.inspireca.design/blog/best-free-animation-resources-for-ui-designers ·
  https://agentgid.com/compare/lottiefiles-vs-rive/
- Rule: save a dated copy of each licence + source URL beside downloaded
  assets in the repo (`assets/licenses/`).

## 6. Animation review checklist (per screen — all must pass)

Global: 200–350ms, easeOutCubic entrances / easeIn exits; respect
reduced-motion (disable stagger/parallax); no animation blocks input >400ms;
60fps on mid-range Android; Hero only for plant photo card→detail.

| Screen | Transition | Staggered entrance | Micro-interactions | Animated chart/counter |
|---|---|---|---|---|
| Splash | Fade+scale to onboarding/home | Leaf draw/grow, wordmark letters | — | — |
| Onboarding | Horizontal slide + parallax illustration | Headline→body→CTA rise | Dot width morph, button press scale 0.98 | — |
| Home empty | Fade-through | Illustration float (gentle loop), text, CTA | CTA pulse once, not looping | — |
| Home populated | Fade-through | Summary card, task rows, grid cards (40ms stagger) | Card press elevation, check bounce | Due/done counters count up, progress ring sweep |
| Plants | Shared-axis | Chips, then cards stagger | Search expand, chip select fill | Result count counter |
| Add/edit | Bottom-sheet / shared-axis up | Fields stagger 30ms | Stepper number roll, chip check draw, error shake (subtle) | — |
| Detail | Hero photo + fade | Stat tiles stagger, schedule rows | Log-care button → check morph + SnackBar undo | Health ring sweep, countdown counter |
| Today | Fade-through | Groups then rows stagger | Swipe complete, check draw + row collapse, haptic | Progress % + ring animate on each completion |
| History | Shared-axis | Chart card, stat tiles | Bar tap tooltip, filter chip morph | Weekly bars grow, streak/total counters |
| Settings | Fade-through | Rows stagger | Toggle thumb spring, theme cross-fade | — |
| Empty/all-done states | Fade+scale in | Illustration → headline → CTA | Success Lottie plays once | — |

## 7. Stitch status

**Blocker (not a password request):** Google Stitch requires signing in with a
personal Google account (free, Google Labs, daily credits; address moved
stitch.withgoogle.com → stitch.google.com, checked 2026-12-16 per source).
It cannot be run anonymously / without Numaan's account, and credentials must
never be asked for. Sources: https://sleek.design/blog/google-stitch-guide ·
https://upskillai.io/google-stitch/ · https://itechtoday.com/2026/10/30/google-stitch-ai-ui-design/
**Ready-to-run prompt + screen spec:** see `STITCH_PROMPT.md` in this folder —
paste into Stitch after Numaan signs in himself; review output against §6
checklist before any build.
