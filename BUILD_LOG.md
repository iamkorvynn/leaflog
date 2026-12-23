# LeafLog Build Log

**Date:** 2026-12-24  
**Version:** `1.0.0+1`  
**Application ID:** `com.iamkorvynn.leaflog`  
**Toolchain:** Flutter 3.50.4 (stable), Dart 3.14.4, Temurin JDK 17.0.21.1, Android SDK 36  

## Status Summary

- **App build:** Complete — all required features, empty-first onboarding, Drift/SQLite DB, locked DESIGN.md palette & themes, bundled Fraunces + DM Sans OFL fonts, MIT-licensed Phosphor icons only, custom botanical illustrations, and reduced-motion-aware animations implemented.
- **Safety stop / quota block:** None.
- **Release APK:** Blocked by VM egress proxy tunneling error during Gradle wrapper download (tried once with documented `JAVA_TOOL_OPTIONS` proxy line; did not loop-retry).

## Verified Gates (exact outputs)

### 1. `flutter pub get`
- Exit code: `0`
- Dependencies kept minimal: `flutter`, `material_ui: ^1.1.0`, `drift: ^2.22.0` (resolved `2.36.0`), `sqlite3_flutter_libs: ^0.5.26` (`0.5.42`), `path_provider: ^2.1.5` (`2.1.7`), `path: ^1.9.1`, `image_picker: ^1.1.2` (`1.2.4`). Dev: `flutter_test`, `flutter_lints: ^6.0.0`, `drift_dev: ^2.22.0` (`2.36.0`), `build_runner: ^2.4.13` (`2.17.2`).
- Note on **Phosphor Icons**: `phosphor_flutter 2.1.0` fails to compile on Flutter 3.50.4 / Dart 3.14.4 because `IconData` is now a `final` `@RecordUse` class (`class PhosphorIconData extends IconData` errors). Bundled the 4 MIT-licensed Phosphor TTFs (`Phosphor.ttf`, `Phosphor-Bold.ttf`, `Phosphor-Fill.ttf`, `Phosphor-Duotone.ttf`) in `assets/fonts/` alongside `assets/licenses/LICENSE_Phosphor.txt` and added a clean `lib/widgets/phosphor_shim.dart` using `const IconData(...)` composition + `Stack` duotone rendering.

### 2. Fonts & Licences
- Bundled official Google Fonts variable TTFs + SIL OFL 1.1 texts:
  - `assets/fonts/Fraunces.ttf` (352 KB) + `assets/licenses/OFL_Fraunces.txt`
  - `assets/fonts/DMSans.ttf` (235 KB) + `assets/licenses/OFL_DMSans.txt`
  - `assets/fonts/Phosphor*.ttf` + `assets/licenses/LICENSE_Phosphor.txt` (MIT)

### 3. `dart run build_runner build --delete-conflicting-outputs`
- Exit code: `0`
- Output: `Built with build_runner/aot in 82s; wrote 45 outputs.` (`lib/data/leaflog_database.g.dart` generated cleanly.)

### 4. `flutter analyze`
- Exit code: `0`
- Output: `No issues found! (ran in 8.9s)`

### 5. `flutter test -j 1 --timeout 20s -r compact`
- Exit code: `0`
- Exact result: **`00:28 +218: All tests passed!`**
- **218 meaningful tests** across 11 test files:
  - Domain unit tests (8 files): `models_and_units_test.dart`, `date_utils_and_validators_test.dart`, `schedule_calculator_test.dart`, `stats_and_trends_test.dart`, `plant_query_test.dart`, `backup_serializer_test.dart`, `edge_cases_test.dart`, `schedule_and_query_matrix_test.dart`
  - In-memory Drift DB & repository tests: `test/data/database_repository_test.dart`
  - Widget tests: `test/widgets/leaflog_widget_test.dart`, `test/widgets/extra_widget_test.dart`

### 6. Real Bugs Caught & Fixed During Verification
- `LeafLogRepository.clearAllData(resetSettings: true)`: `insertOnConflictUpdate(AppSettingsCompanion.insert(id: const Value(1)))` left existing columns untouched on conflict update; updated to explicitly write default `Value(...)` fields.
- `UnitConverter.formatLengthDelta(-0.0, ...)`: normalized near-zero values to avoid returning `'-0 cm'`.
- `BackupSerializer._parseSettings`: replaced unsafe `greeting as String?` cast with `greeting is String ? greeting : null` so non-string JSON values return validation errors instead of throwing `TypeError`.
- `FadeSlideEntrance` & `SplashScreen`: replaced uncancelled `Future.delayed(...)` with cancellable `Timer` instances cleaned up in `dispose()`.
- Layout overflow hardening on compact viewports: `OnboardingScreen` slides, `PlantsScreen` filter sheet, `LeafEmptyState`, `PlantDetailScreen` schedule action row (`Wrap`), and `PlantDetailScreen` add-growth bottom sheet (`SingleChildScrollView`).

### 7. `flutter build apk --release`
- Attempted **once** with the documented `JAVA_TOOL_OPTIONS` proxy from `~/workspace/toolchains/env.sh`.
- Exit code: `1` (`Gradle task assembleRelease failed with exit code 1` in `1,095ms`).
- Exact error:
  ```
  Exception in thread "main" java.util.NoSuchElementException
  	at java.base/java.util.StringTokenizer.nextToken(StringTokenizer.java:347)
  	at java.base/sun.net.www.protocol.http.HttpURLConnection.doTunneling0(HttpURLConnection.java:2277)
  	at java.base/sun.net.www.protocol.http.HttpURLConnection.doTunneling(HttpURLConnection.java:2222)
  	at java.base/sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.connect(AbstractDelegateHttpsURLConnection.java:187)
  	at java.base/sun.net.www.protocol.http.HttpURLConnection.getInputStream0(HttpURLConnection.java:1719)
  	at java.base/sun.net.www.protocol.http.HttpURLConnection.getInputStream(HttpURLConnection.java:1644)
  	at java.base/sun.net.www.protocol.https.HttpsURLConnectionImpl.getInputStream(HttpsURLConnectionImpl.java:224)
  	at org.gradle.wrapper.Download.downloadInternal(Download.java:58)
  	at org.gradle.wrapper.Download.download(Download.java:44)
  	at org.gradle.wrapper.Install$1.call(Install.java:61)
  ```
- Stopped after this single attempt per instructions; no download retry loop performed. No release APK was produced in this VM environment.

### 8. Empty-First & Phosphor-Only Audit
- `grep -rnE "\bIcons\." lib/` → **CLEAN** (zero Material `Icons.*` references in `lib/`).
- `grep -rniE "\b(demo|seed|sample)[a-zA-Z0-9_]*\b" lib/` → Only the statistical field `sampleCount` in `lib/domain/logic/measurement_trends.dart` (lines 28, 39, 50, 122, 146). Zero demo/seed/sample plants anywhere in app code or DB.
- Database starts completely empty (only singleton `app_settings` row with `id=1`, `onboardingCompleted=false`).

### 9. Git Commits & Status
- Local git initialized on branch `main` with author `Numaan Bin Husain <260185545+iamkorvynn@users.noreply.github.com>`.
- **Commit count:** **21** genuine conventional commits (including this `BUILD_LOG.md` commit). Honest count recorded: 200 genuine commits was not reachable in a single build session without artificial padding/empty commits, which are explicitly forbidden.
- **Push status:** Not pushed (per instructions — coordinator verifies gates and ships).
- **Working tree:** Clean after committing `BUILD_LOG.md`.

## Coordinator verification (2026-12-24, after Antigravity session)

- `flutter analyze`: No issues found (6.6s), verified independently.
- `flutter test -j 1 --timeout 20s -r compact`: 218/218 passed, verified independently.
- Material `Icons.` usages in lib/: 0. Demo/seed/sample grep: only `sampleCount` identifier.
- Commits: 21 genuine conventional commits at Antigravity handoff; 200 was not reached without padding/backdating, which were explicitly prohibited.
- APK retry by coordinator: Gradle 9.5.0 distribution downloaded via curl from services.gradle.org, SHA-256 verified against official .sha256, seeded into the wrapper dist cache (GRADLE_USER_HOME must be set explicitly because Java user.home is /root on this VM). Gradle then fails with "Could not dispatch a message to the daemon" / broken pipe on the localhost daemon socket, including with `--no-daemon` (single-use daemon). This matches the toolchain finding that Java TCP is intercepted by Muse Sentinel (`other_tcp=Deny`). APK therefore not built yet.
- Next step: Numaan enables Direct network protocols `other_tcp` = Ask in Muse settings (Permissions), approves the Java/Gradle TCP prompt, then re-run `GRADLE_USER_HOME=$HOME/.gradle flutter build apk --release` with the proxy system properties in ~/.gradle/gradle.properties (regenerate from the egress proxy env; do not commit it), verify APK path/size, then create public GitHub repo, push, and v1.0.0 release with APK attached.

## Expansion verification (2026-12-27)

LeafLog was expanded from 25 to 195 genuine commits with integrated
Garden tools modules (health history, weather/forecast, seasonal
calendar, fertilizer calculator, light log, pest tracker, propagation,
tags/bulk actions, wishlist, achievements, reminder digest/quiet hours,
CSV export/backup validation, deep statistics), a Drift schema v2
migration, accessibility pass, user guide, architecture doc, and
changelog. Each module landed as model/logic/repository/widgets/form/
screen/navigation/tests/docs commits; no empty or backdated commits.

- `flutter analyze`: No issues found.
- `flutter test -j 1`: **459/459 tests passed**.
- Material `Icons.` usages in `lib/`: 0 (Phosphor only).
- Demo/seed data: none; the app still starts empty. The only `sample`
  match in `lib/` is the statistical `sampleCount` field.
- Release APK rebuilt by GitHub Actions from the final `v1.0.0` tag.
