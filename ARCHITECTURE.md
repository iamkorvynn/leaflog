# LeafLog Architecture

LeafLog is an offline-first Flutter app. All user data lives in an
on-device Drift/SQLite database (`leaflog.sqlite`); there are no accounts,
analytics, or network calls. The app starts completely empty.

## Layers

- **`lib/domain/models/`** — immutable record classes and enums with
  `storageKey` / `label` / `tryParse`, one file per feature module
  (`health_records.dart`, `weather_records.dart`, …).
- **`lib/domain/logic/`** — pure, Flutter-free calculators and rules per
  module (scheduling, health trends, weather adjustment, seasonal pacing,
  fertilizer dosing, light adequacy, pest recovery, propagation timing,
  tags, wishlist, achievements, digest/quiet hours, CSV/backup export,
  deep statistics). Every rule is unit-tested without a database or UI.
- **`lib/data/`** — Drift schema (`leaflog_database.dart`, schema v2),
  the core `LeafLogRepository`, and one repository *extension* per module
  (`health_repository.dart`, …) exposing watch streams and CRUD over the
  shared database. Extensions use `repositoryNow()` / `nullIfBlank()`
  helpers so clock injection and trimming stay consistent in tests.
- **`lib/state/`** — `LeafLogController` (ChangeNotifier) subscribes to
  the core streams (plants, schedules, logs, growth notes, settings) and
  exposes derived state; `LeafLogScope` provides it to the tree. Module
  screens consume their own repository streams with `StreamBuilder`, so
  new modules never need controller changes.
- **`lib/screens/`** — one screen + one form/sheet file per module, plus
  the core Home / Plants / Today / Profile shell. `GardenHubScreen`
  ("Garden tools") links every module; plant-scoped modules also link
  from plant detail.
- **`lib/widgets/`** — shared motion primitives (`FadeSlideEntrance`,
  `AnimatedCounter`, `AnimatedProgressRing`, `BouncyPress`,
  `LeafPageRoute`, all reduced-motion aware), the Phosphor icon shim,
  botanical `CustomPainter` illustrations, and per-module widgets.
- **`lib/theme/`** — the locked DESIGN.md palette (Cream / Deep Olive /
  Soft Sage / Terracotta) and Fraunces + DM Sans type ramp, light + dark.

## Database (schema v2)

Core tables: `plants`, `care_schedules`, `care_logs`, `growth_notes`,
`app_settings` (singleton). Schema v2 added `health_snapshots`,
`weather_entries`, `fertilizer_logs`, `light_logs`, `pest_incidents`,
`pest_treatments`, `propagations`, `plant_tags`, `wishlist_items`,
`achievement_unlocks`, `saved_filters`, `plant_photos`, plus quiet-hours,
digest, and hemisphere columns on `app_settings`. The v1→v2 migration
creates the new tables and adds the columns; existing data is untouched.
Foreign keys cascade from plants (propagation parent uses `SET NULL`).
Clear-all and backup import delete child tables first, in FK-safe order,
and a v1 backup import preserves v2-only settings.

## Conventions

- **Empty-first:** no pre-populated plants or records, ever. Weather is
  manual entry only; nothing is fabricated.
- **Phosphor only:** icons come from the bundled MIT Phosphor TTFs via
  `phosphor_shim.dart`; Material `Icons.*` never appears in `lib/`.
- **Animations everywhere:** staggered entrances, animated counters,
  rings, and charts, with reduced-motion and large-text support
  (text scaling clamped to 0.85×–1.6×, settled-value semantics).
- **Undo:** destructive actions offer SnackBar undo that restores the
  exact record (including schedule rollback for care logs).
- **Honest preferences:** reminders/digest are preference-only in
  v1.0.0 — no background notifications are scheduled, and the UI says so.

## Verification

`flutter analyze` (clean) and `flutter test -j 1` cover domain logic,
in-memory Drift repositories, and widget flows per module. Release APKs
are built by GitHub Actions (`.github/workflows/release-apk.yml`,
JDK 21), which runs analyze + tests before building.
