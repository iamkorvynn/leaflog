# LeafLog User Guide

LeafLog is a calm, offline-first plant-care tracker. It **starts completely empty** with no pre-populated plants, no accounts, no cloud sync, and no network calls — everything you record stays in a local SQLite database on your device.

## Getting Started

1. **Onboarding**: Step through the three brief intro screens or tap **Skip** at any time to go straight to your empty home screen.
2. **Add your first plant**: Tap **Add plant** from Home, Plants, or the floating action button. Enter a name and watering interval (required), plus optional details:
   - Species, room, and light level (Low, Medium, Bright indirect, Direct)
   - Optional fertilizing, misting, and pruning intervals
   - Target temperature and humidity
   - Local photo from your camera or gallery
   - Last-watered (or other care) date and freeform notes
3. Tap **Save plant** to create the plant and its care schedules automatically.

## Home

- **Greeting & header actions**: Displays a time-of-day greeting (plus your optional name from Settings), a **Garden tools** button, and a quick shortcut to **History & stats**.
- **Care snapshot**: Shows today's completion ring alongside animated Due, Overdue, and Done counters. Tap the card to jump to Today.
- **Today's tasks**: Lists up to three actionable tasks with one-tap completion and **Undo** via SnackBar.
- **Rooms & My plants**: Filter by room chip or open any plant from the 2-column grid.

## Plants

- Search across plant names, species, rooms, and notes.
- Toggle between **Grid** and **List** views.
- Use **Filter & sort** to filter by room, light level, due status, or archived state, and sort by due date, name, room, recently added, or recently watered.
- When no plants match your filters, tap **Clear filters** to reset.

## Plant Detail

- View the plant's photo header, health/adherence ring, and care stat tiles (converted to your chosen Metric or Imperial units).
- Log care actions (**Watered**, **Fed**, **Misted**, **Pruned**, **Repotted**) with instant schedule updates and **Undo**.
- Snooze or skip upcoming tasks from the care schedule section.
- Record **Growth notes** with optional height, leaf count, and observations; LeafLog calculates trends automatically once multiple measurements exist.
- Edit, archive/unarchive, or delete the plant (with **Undo** on delete).

## Today

- Tasks are grouped by care action (Water, Mist, Feed, Prune, Repot).
- A progress ring tracks daily completion percentage as you check items off.
- Swipe or tap the check circle to complete a task; tap **Undo** in the SnackBar to roll back both the log and schedule.
- Once everything due is completed, LeafLog shows an all-done state.

## History & Stats

- View a 7-day animated care bar chart; tap any bar to inspect that day's count.
- Track current and longest care streaks and action totals.
- Filter the global care log by action type.

## Profile & Settings

- **Appearance**: Choose System, Light, or Dark theme.
- **Units**: Switch between Metric (cm, °C) and Imperial (in, °F).
- **Reminder preference**: Stores your preferred reminder toggle and time locally (preference-only in this version; no background push scheduling).
- **Backup & data**:
  - **Export data as JSON** to copy or save a validated backup snapshot.
  - **Import data from JSON** to validate and atomically restore a backup.
  - **Clear all data** to erase local plant records after confirmation.
- **About & licences**: View LeafLog's privacy notes and bundled licences for Fraunces, DM Sans, Phosphor Icons, and open-source packages.

## Garden Tools

Open **Garden tools** from the top bar on **Home** to reach utilities and reference pages from one place. Currently available:

- **Health history**: Track dated plant health scores, grades, trends, and sparklines over time.
- **History & stats**: Jump directly to your weekly care chart, streaks, and log history.
- **About & licences**: Review LeafLog's offline privacy details and open-source licences.

Additional garden tools will appear in this hub as they are added.

## Health History

Open **Health history** from **Garden tools** to view scores across your garden, or from any **Plant detail** screen to filter to a single plant.

- **Summary card**: Shows your latest score ring, qualitative grade (Thriving, Healthy, Watch, Struggling, or Critical), trend direction vs the previous snapshot (with a 2-point deadband), average, best, lowest, and total count.
- **Score trend chart**: An animated sparkline plots your recorded scores chronologically and displays a 3-point moving average once two or more snapshots exist.
- **Record snapshot**: Pick a plant, drag the 0–100 score slider (or tap **Use current computed score** to pull the plant's schedule adherence score), choose a date, and add an optional note.
- **Undo delete**: Removing a snapshot shows a SnackBar with **Undo** to restore it.
- **Check-in nudge**: If no snapshot exists or the latest is older than 14 days, LeafLog highlights that it is time for a fresh check-in.

## Weather & Forecast

Open **Weather & forecast** from **Garden tools** or the **Weather & watering forecast** shortcut on **Today**. LeafLog never fetches or invents weather data — all observations are entered manually.

- **Log weather**: Choose a condition (Sunny, Cloudy, Rainy, Humid, Dry, Cold, Hot, or Windy), optionally enter temperature (in your Metric or Imperial unit), humidity (0–100%), rainfall (0–500 mm), a date, and a short note.
- **7-day summary**: Shows average temperature, average humidity, total rainfall, dominant condition, and a daily rainfall bar chart across the past 7 days.
- **Watering adjustment**: Computes a day shift from `-2` to `+3` days based on recent observations (heavy rain ≥5 mm in 2 days `+2`, rainy condition `+1`, humidity ≥75% `+1`, low humidity ≤30% `-1`, temperature ≥30°C `-1`, ≤10°C `+1`, dry + hot `-1`, windy `-1`). If no entry was logged in the last 3 days, the forecast is marked stale and paused.
- **Apply to watering**: When the adjustment is positive, tap **Apply to watering** and confirm to snooze your active plants' watering schedules by those days. If the adjustment is 0 or negative, no delay is applied automatically.
- **Undo delete**: Removing a weather entry shows a SnackBar with **Undo** to restore it.


## Seasonal Calendar

Open **Seasonal calendar** from **Garden tools** to see how the current meteorological season shapes your plant care across the next 60 days.

- **Season progress**: Displays your current season, hemisphere month span, an animated progress ring, and the countdown to the next season change.
- **Hemisphere toggle**: Switch between **Northern** and **Southern** hemisphere right on the calendar screen or under **Profile & settings → Hemisphere**. Your choice is saved locally.
- **Care focus**: Lists practical priorities for the current season.
- **Seasonal care guide**: Tap the **info** button in the top bar to open a reference sheet comparing all four seasons, including watering and fertilizing pace multipliers.
- **Next 60 days**: Groups your active plants' upcoming scheduled tasks by month. Tap any task to open that plant's detail screen.

## Fertilizer Calculator

Open **Fertilizer calculator** from **Garden tools** to manage feedings across your garden, or from any **Plant detail** screen (**Fertilizer log**) to filter to a single plant.

- **Mix calculator**: Adjust water volume with the stepper buttons or slider (`0.25–10 L`), enter your label concentration (`mL/L`), and choose a strength preset (**Quarter ¼×**, **Half ½×**, **Full 1×**, or **Double 2×**). The card highlights a simple seasonal suggestion based on the current month and your saved hemisphere.
- **Log this mix**: Tap **Log this mix** to open the feeding form prefilled with the effective concentration (`mL/L`) and total mix volume (`mL`). Add the product name, optional N-P-K percentages, date, and note.
- **Nutrient estimates**: When N-P-K values are entered, LeafLog estimates grams delivered using a liquid concentrate density approximation of `1.0 g/mL` (`concentrate mL = (volume mL / 1000) × concentration mL/L`, then `grams ≈ concentrate mL × (pct / 100)`) and displays animated N/P/K bars.
- **Summary & overdue check**: Shows days since last feed, average interval between feedings, monthly mix volume, and an **Overdue** badge when a plant's last recorded feeding exceeds its configured fertilizing interval.
- **Undo delete**: Removing a feeding log shows a SnackBar with **Undo** to restore it.

## Light Log

Open **Light log** from **Garden tools** to view entries across your garden grouped by plant, or from any **Plant detail** screen to filter to a single plant with an adequacy summary ring.

- **Log light exposure**: Pick a plant, drag the hours slider (`0–16 h` in `0.5 h` steps), optionally record an illuminance reading in **lux**, add a spot/location and date, and save a note. The form previews live adequacy and lux category labels as you adjust values.
- **Target ranges**: LeafLog compares daily hours against documented bands by plant light level: **Low** (`2–4 h`), **Medium** (`4–6 h`), **Bright indirect** (`6–8 h`), and **Direct sun** (`6–10 h`).
- **Adequacy analysis**: Shows percent on target, Low/Adequate/High counts, 7-day average daily hours, consecutive adequate-day streak, and tailored placement advice.
- **Weekly light bars**: An animated 6-week bar chart highlights daily averages (with a shaded target band when scoped to a single plant). Tap any bar or week label to inspect that week.
- **Undo delete**: Removing a light entry shows a SnackBar with **Undo** to restore it.


## Pests & Disease

Open **Pests & disease** from **Garden tools** to track incidents across your garden, or from any **Plant detail** screen to focus on a single plant.

- **Log an incident**: Choose a plant, enter the pest or disease name, select a severity (**Low**, **Moderate**, **High**, or **Critical**) and status (**Active**, **Treating**, **Monitoring**, or **Resolved**), pick the detected date, and add an optional note.
- **Filter & prioritize**: Filter between **All**, **Open**, and **Resolved** incidents. Open incidents are sorted with the highest severity and longest-open entries first.
- **Summary metrics**: View counts of open, resolved, and treatment-overdue incidents, average resolution time once incidents are resolved, and a breakdown by severity.
- **Treatment cadence**: LeafLog computes the next treatment due date from your latest treatment (or detection date when untreated) using severity-based intervals (Critical 2 days, High 3 days, Moderate 5 days, Low 7 days) and flags overdue follow-ups.
- **Detail & treatment log**: Tap any incident to open its detail sheet, update its status, view recovery progress, log treatments (automatically shifting an **Active** incident to **Treating**), or delete individual treatments.
- **Undo delete**: Deleting an incident shows a SnackBar with **Undo** to restore both the incident and its logged treatments.


## Propagation

Open **Propagation** from **Garden tools** to track cuttings and divisions across your garden, or from any **Plant detail** screen (**Propagations**) to focus on a single parent plant.

- **Add a propagation**: Choose an optional parent plant (leave it as **None (standalone cutting)** when starting without a parent record), pick a method (**Water**, **Soil**, **Division**, **Leaf cutting**, **Stem cutting**, or **Air layering**), choose an initial status, set the start date, and add an optional note.
- **Rooting windows**: LeafLog tracks elapsed days against typical rooting estimates by method (Division 7 days, Water 14 days, Stem cutting 18 days, Soil 21 days, Leaf cutting 28 days, Air layering 42 days) and flags active entries that run past the estimate.
- **Summary metrics**: View your success rate ring (rooted and potted over decided outcomes), average days to root once entries carry a rooted date, counts by lifecycle stage, and an overdue alert banner when needed.
- **Filter by status**: Switch between **All**, **Started**, **Rooting**, **Rooted**, **Potted**, and **Failed** using the filter chips.
- **Advance status**: Tap any propagation to open its detail sheet with an animated status stepper, recorded milestone dates, one-tap next-stage action (e.g., **Mark as rooted**, **Mark as potted**), and direct status chips.
- **Deleting a parent plant**: Existing propagations stay in your tracker with their parent plant link cleared so rooting history is preserved.
- **Undo delete**: Removing a propagation shows a SnackBar with **Undo** to restore the entry and its milestone dates.

## Tags & Bulk Actions

Group plants with tags (for example "balcony" or "pet safe") from
**Garden tools → Tags & bulk actions** or the leaf button on **My plants**.
Tap a tag collection to filter the list, select plants with the checkboxes,
then archive, unarchive, water, or tag them all at once. Tag names are
stored lower-case; duplicates are ignored.

## Wishlist

Keep a list of plants you hope to acquire from **Garden tools → Wishlist**
(or the sparkle button on **My plants**), each with priority, an optional
target price, and notes. Mark an item acquired when it comes home, then use
**Add as plant** to start tracking its care. Prices are stored as plain
amounts; LeafLog does not assume a currency.

## Streaks & Achievements

**Garden tools → Streaks & achievements** (or the sparkle button on Home)
shows your current and longest care streaks plus milestones earned from
your own plants, care logs, and growth notes — first plant, care-action
totals, streak lengths, rooms, and more. Unlocks are saved on device with
the date you earned them.

## Reminder Digest & Quiet Hours

**Profile → Reminder digest & quiet hours** previews one daily summary of
overdue, due-today, and due-tomorrow care, with a digest time and quiet
hours (overnight windows such as 22:00–07:00 are supported; a digest that
would land in quiet hours is held until they end). Reminders are
preference-only in this version — LeafLog does not schedule background
notifications — and the preview can be copied as plain text.

## Export & Backup Tools

**Profile → Export & backup tools** generates CSV for plants, care logs,
and growth notes (tap a kind to view and copy it), and lets you paste a
JSON backup to validate it in detail — format version, record counts,
duplicate ids, and broken references — before deciding to import.
Validation never changes your data; importing replaces everything and
asks for confirmation first.

## Deep Statistics

**Garden tools → Deep statistics** (or the chart button on History &
stats) breaks your care history down by room and species, charts weekly
adherence (completed vs skipped care over the last eight weeks), shows
the mix of action types, and scores care consistency from recent active
days and your completed-vs-skipped ratio. Tap a room to see its plants.
