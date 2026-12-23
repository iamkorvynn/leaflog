# LeafLog v1.0.0 Release Notes

**Release date:** 2026-12-27  
**Version:** `1.0.0+1`  
**Application ID:** `com.iamkorvynn.leaflog`

## Verification

- `flutter analyze`: clean, no issues.
- `flutter test -j 1`: 459/459 tests passed.
- Release APK (`leaflog-1.0.0.apk`) built by GitHub Actions on the `v1.0.0` tag, which re-runs analyze and the full test suite before building.

## Highlights

- First public release of **LeafLog**, an offline-first plant-care tracker built with Flutter and Material 3.
- Empty-first onboarding (3 calm screens with Skip, no account, no paywall) ending at an empty garden ready for your first plant.
- Local Drift/SQLite storage with foreign keys, cascading deletes, indexes, and transactional care completion with exact Undo rollback.
- Complete plant management with optional local photos, light levels, watering/fertilizing/misting/pruning intervals, environment targets (unit-aware Metric/Imperial), notes, and archive support.
- Daily **Today** checklist grouped by care action with animated progress ring, swipe/tap completion, Undo SnackBar, and all-done state.
- **Plant detail** view with Hero photo header, animated care ring, duotone stat tiles, schedule snooze/skip actions, quick care logging, growth notes with trend calculation, and filterable care history.
- **History & stats** view with animated weekly bar chart, tap tooltips, streak tracking, totals, and global filterable history log.
- **Backup & restore**: strict versioned JSON export/import with full schema, enum, range, and foreign-key validation.
- **Themes & accessibility**: System, Light, and Dark themes locked to LeafLog's palette; bundled Fraunces & DM Sans OFL fonts; Phosphor Icons exclusively; reduced-motion support.

- **Garden tools**: health history, manual weather + watering forecast, seasonal calendar, fertilizer calculator, light log, pest & disease tracker, propagation tracker, tags & bulk actions, wishlist, streaks & achievements, reminder digest with quiet hours, CSV export + backup restore validation, and deep statistics — all offline, all starting empty. See USER_GUIDE.md and CHANGELOG.md.

## Known Limitations

- Reminder settings persist locally as user preferences only; OS-level scheduled background notifications are not enabled in v1.0.0.
- Android release builds signed with debug keys until a production keystore is configured.
