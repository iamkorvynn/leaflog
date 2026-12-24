# LeafLog

A calm, offline-first Flutter plant-care tracker. **LeafLog starts completely empty** — no pre-populated plants, no accounts, no paywalls, and no analytics.

## Features

- **Local Drift/SQLite database** with foreign keys, cascading deletes, and indexes across `plants`, `care_schedules`, `care_logs`, `growth_notes`, and `app_settings`.
- **Full plant CRUD**: name, species (free text), room, light level, watering/fertilizing/misting/pruning intervals, target temperature & humidity, optional local photo (`image_picker`), notes, and archive state.
- **Smart care scheduling**: computes next due dates, due today, overdue days, snooze (with unsnooze), skip, health/adherence score, and exact schedule rollback on Undo.
- **Today checklist**: grouped by action (Water, Mist, Feed, Prune, Repot), animated progress ring, swipe/tap completion with SnackBar Undo, and celebratory all-done state.
- **Growth notes & trends**: dated height, leaf count, and observations with direction, delta, percent change, and weekly rate calculations.
- **Search, filter & sort**: search across name/species/room/notes; filter by room, light level, due status, and archived state; sort by due soonest, name, room, recently added, or recently watered; grid/list toggle.
- **History & stats**: animated 7-day bar chart with tap tooltip, current/longest streak counters, action totals, per-plant and global filterable care logs with Undo/delete.
- **Profile & settings**: theme (System / Light / Dark), units (Metric / Imperial), persisted reminder preference (preference-only in v1.0.0 — no background push scheduling), validated JSON backup export/import, clear all data with confirmation, and About & licences.
- **Design & motion**: Material 3 (`NavigationBar`, tonal cards, floating SnackBars), locked Cream / Deep Olive / Soft Sage / Terracotta palette, bundled Fraunces & DM Sans variable fonts, Phosphor Icons exclusively, custom botanical `CustomPainter` illustrations, Hero transitions, staggered entrances, animated counters/rings/charts, and reduced-motion support.

## Privacy & Local-Only Design

LeafLog stores 100% of your data locally in an on-device SQLite database (`leaflog.sqlite`). There are no accounts, cloud sync services, analytics, or network calls.

## Build Instructions

```bash
source ~/workspace/toolchains/env.sh
flutter pub get
dart run build_runner build
flutter analyze
flutter test
flutter build apk --release
```

## Design Specification

See [DESIGN.md](DESIGN.md) and [STITCH_PROMPT.md](STITCH_PROMPT.md).

## Licences

- **Fraunces typeface** — SIL Open Font License 1.1 ([assets/licenses/OFL_Fraunces.txt](assets/licenses/OFL_Fraunces.txt))
- **DM Sans typeface** — SIL Open Font License 1.1 ([assets/licenses/OFL_DMSans.txt](assets/licenses/OFL_DMSans.txt))
- **Phosphor Icons** — MIT License ([assets/licenses/LICENSE_Phosphor.txt](assets/licenses/LICENSE_Phosphor.txt))
- **Botanical illustrations** — Original procedural `CustomPainter` artwork authored for LeafLog.
- **Third-party Dart/Flutter packages** — Viewable in-app under **Profile → About & licences → Open-source package licences**.
