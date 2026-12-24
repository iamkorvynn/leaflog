# LeafLog — Stitch prompt (ready to run)

**Status:** Stitch requires a personal Google account sign-in (free, Google
Labs). Run this after signing in yourself at stitch.google.com — never share
credentials. Full spec: `DESIGN.md` in this folder.
Sources: https://sleek.design/blog/google-stitch-guide ·
https://upskillai.io/google-stitch/

## Master prompt (paste first)

```
Design a mobile app called LeafLog, a calm plant-care tracker for Flutter,
Material 3 structure. It starts completely empty — show designed empty states,
never demo plants or fake data in first-run screens.

Palette (exact): background cream #F5F3EC, cards #F5EFE0, primary deep olive
#344E41, garden green #588157 (large icons/charts only), soft sage #9CAF88,
sage mist #DAD7CD, terracotta accent #C97B5C (decorative only), error clay
#9C4221, ink text #1F2A22, white on primary. 60% cream, 30% olive/sage,
10% terracotta. Tonal elevation, no heavy shadows.
Type: Fraunces (600) for display/headlines, DM Sans for all UI/body.
Shape: chips fully rounded, inputs 14px radius, buttons 16px, cards 20px,
bottom sheets 28px. 20px screen padding, 16px card gaps.
Icons: Phosphor style only — regular weight default, filled when selected,
duotone (sage fill, olive stroke) in stat tiles. No other icon set.
Bottom navigation (Material 3 NavigationBar, pill indicator): Home, Plants,
Today (badge with due count), Profile. Extended FAB "Add plant" in terracotta.
Motion notes on every screen: staggered entrances, animated counters and
progress rings, check-draw micro-interactions, Hero transition on plant photo.
```

## Screen prompts (run one per screen, in order)

1. **Onboarding ×3:** "Three onboarding screens, cream background, flat
   botanical illustration recoloured sage/garden-green/terracotta, Fraunces
   headline, DM Sans body, Skip top-right, animated page dots, primary button
   #344E41: (1) Care that remembers for you (2) Water, light, feed — on
   schedule (3) Start with one plant. No account, no paywall."
2. **Home empty:** "Home screen, greeting 'Good morning', empty state with
   potted-plant illustration, headline 'No plants yet', one line 'Add your
   first plant and LeafLog will track its care.', primary CTA 'Add plant'.
   Bottom nav visible. No demo data."
3. **Home populated (user's own data placeholder style):** "Home with today's
   summary card (animated counters: due today, done, progress ring), today's
   task rows with circular checks, My Plants two-column grid of photo cards
   with room chip and next-water countdown, rooms row."
4. **Plants list:** "Search bar, room filter chips, plant list cards, sort
   control; also show the no-results empty state variant."
5. **Add plant:** "Form: photo picker, name, species, room, light-level
   choice chips, watering-interval stepper, last-watered date, notes, inline
   validation, Save button. Labels always visible."
6. **Plant detail:** "Large photo hero, animated health ring, stat tiles
   (Water, Light, Temperature, Humidity) with duotone icons, next-care
   schedule, Log care actions (Watered, Fed, Misted, Repotted), filterable
   history list."
7. **Today:** "Checklist grouped by Water / Feed / Mist, progress ring with
   percentage, swipe-to-complete rows, all-done celebratory empty state."
8. **History/stats:** "Weekly care bar chart in sage/garden green with
   animated bars, streak and total counters, empty state variant."
9. **Profile/settings:** "Theme selector (System/Light/Dark), notifications
   toggle, export/clear data, About & licences row. Dark-theme variant of
   Home as an extra screen: background #14201A, cards #1F2A22, primary
   #9CAF88, text #F5F3EC."

## Review gate after generation
Check every screen against DESIGN.md §6 (transitions, stagger, micro-
interactions, animated charts/counters), §2 contrast rules (no small text in
#588157/#C97B5C), Phosphor-only icons, and empty-first/no-demo-data. Regenerate
any screen that invents demo plants on first-run screens.
