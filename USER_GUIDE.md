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
