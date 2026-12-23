# LeafLog build prompt for Antigravity

Work ONLY in ~/workspace/daily-apps/LeafLog. Read DESIGN.md and STITCH_PROMPT.md first and follow them.

Toolchain: run `source ~/workspace/toolchains/env.sh` in every shell. Flutter 3.50.4, Dart 3.14.4, Temurin JDK 17, Android SDK 36. Java/Gradle direct TCP may be blocked by the VM egress policy (other_tcp=Deny); Dart/curl use the proxy env vars. If Gradle network fails, record the exact error in BUILD_LOG.md, keep going with analyze/tests, and do not loop-retry downloads. Try the documented JAVA_TOOL_OPTIONS proxy line in env.sh comments once for Gradle.

Build LeafLog, a real Flutter Android plant-care app, version 1.0.0+1, applicationId com.iamkorvynn.leaflog (or similar reverse-domain). Starts EMPTY: no demo/seed/sample plants anywhere in code, DB, tests fixtures presented as app data, or screenshots. Onboarding ends at add-first-plant empty state.

Features required:
- Drift/SQLite local database: plants, care schedules, care log/history, growth notes/measurements, settings. Migrations sane, foreign keys, indexes where useful.
- Plants CRUD: name, species, location/room, light level, water needs/interval, fertilizing interval, pruning interval, last care dates, photo path (image_picker if feasible; otherwise stored path field), notes, archived flag.
- Schedule/due logic: next due, due today, overdue days, completing a care action advances schedule and writes history, snooze/skip if feasible.
- Care log/history per plant and global, filter by action, undo/delete log entry.
- Growth notes/measurements: dated height/leaf count/note, trend calculation.
- Search/filter/sort plants by name/species/room/light/due status.
- Home dashboard: greeting, due today/overdue/done counters animated, today's tasks, plants grid, empty state.
- Detail screen: hero, health/due ring animated, stat tiles, schedule, log actions, history.
- Add/edit flows with validation, delete with confirmation/undo.
- Today checklist grouped by action, progress ring, complete with undo, all-done state.
- Stats/history: weekly care chart animated (custom painter ok), streaks/totals, empty state.
- Onboarding 3 screens, skip, no account/paywall.
- Settings: theme system/light/dark persisted, units (metric/imperial for measurements), notifications preference persisted (preference only is acceptable; do not fake scheduled notifications), export/import JSON of all user data with validation and round-trip tests, clear all data with confirmation, about/licences.
- Design: palette/type/components/animation checklist in DESIGN.md exactly. Phosphor icons ONLY (phosphor_flutter), no Material icons. Material 3, NavigationBar, animations everywhere: page transitions, staggered entrances, micro-interactions, animated counters/rings/charts, Hero where appropriate. Respect reduced-motion/accessibility semantics where feasible.
- Fonts: bundle Fraunces + DM Sans OFL TTFs if downloadable via curl from official Google Fonts sources, include licence; otherwise use google_fonts package and note it in BUILD_LOG.md. Do not commit fonts with unclear licence.

Dependencies: keep minimal and current compatible versions. Suggested: drift, sqlite3_flutter_libs, path_provider, path, phosphor_flutter, image_picker. Dev: drift_dev, build_runner. Avoid adding packages you do not use.

Tests: hundreds of meaningful tests green. Unit tests for schedule/due/overdue/streak/stats/search/filter/sort/export-import validation/measurement trends/date logic; DB tests with in-memory Drift; widget tests for empty states, onboarding, add plant validation, home counters, today completion, detail, settings. No trivial padding tests (no expect(true,true), no duplicate loops just to inflate count). Aim genuinely for 200+ tests through thorough coverage of logic branches.

Commits: initialise git in this directory if needed, configure a local git identity only if missing (use Numaan / iamkorvynn public identity already known; do not invent an email — check gh api user / git config first, use GitHub noreply format if needed). Commit in meaningful granular units as features/tests/docs land, conventional messages. Target the daily loop's 200 commits ONLY through genuine granularity; NEVER backdate, empty-commit, or pad. If 200 genuine commits is not reachable in this session, report the actual count honestly in BUILD_LOG.md.

Gates before finishing, record exact outputs in BUILD_LOG.md:
- flutter pub get
- dart run build_runner build (if Drift codegen used)
- flutter analyze (must be clean)
- flutter test (exact count, all green)
- flutter build apk --release (record path/size; if Gradle network blocks it, record exact error once)
- git log --oneline count, git status clean or list uncommitted
- grep proof of no demo/seed data

Also write README.md (features, screenshots placeholder none, build instructions, licences, privacy/local-only), RELEASE_NOTES.md for v1.0.0, and keep DESIGN.md/STITCH_PROMPT.md in repo.

Do not push to GitHub in this Antigravity session; the coordinator will verify gates and ship. Do not expose tokens. Stop and record plainly in BUILD_LOG.md if you safety-stop or quota blocks; do not silently retry in a loop.
