# Public Transit Route Notes - Implementation Plan

## Goal

Public Transit Route Notes is an offline-first mobile companion for commuters to save public transit routes, record useful stops and transfer details, and review notes quickly. The app should open to a polished route dashboard with clear navigation, persistent local data, light and dark themes, and no account or login requirement.

"Done" means a commuter can browse saved routes, search or filter them, add a route and its stops, record a note, mark favorites, view route details, and switch themes without needing a network connection.

## Screens

- Dashboard: search routes, filter favorite/all routes, show route summaries and quick route creation.
- Route Detail: show route metadata, stops, transfer notes, schedule text, and editable route information.
- Add/Edit Route: create or update a route, origin, destination, line name, mode, stops, and personal notes.
- Stops: manage ordered stops and transfer notes for a selected route.
- Favorites: a focused view of saved favorite routes.
- Settings: choose light, dark, or system theme and review app information.

## Bottom Navigation

- Home
- Favorites
- Settings

## Data Model

- `TransitRoute`: id, name, lineCode, mode, origin, destination, colorHex, isFavorite, notes, createdAt, updatedAt, and ordered stops.
- `TransitStop`: id, name, area, sequence, transferInfo, and arrivalNote.
- Persistence: `shared_preferences` stores JSON-encoded route data and theme preference, providing a dependency-light offline-first implementation.
- Seed data: a small set of sample routes is inserted only when no saved routes exist.

## Theme and Folder Structure

- Material 3 with warm neutral surfaces, deep transit-blue primary color, and accessible contrast.
- Light and dark variants are both supported; theme mode follows the saved preference or system default.
- `lib/app.dart`: app composition, navigation shell, and theme mode state.
- `lib/main.dart`: application entry point.
- `lib/models/`: route and stop data models.
- `lib/services/`: JSON persistence and route repository operations.
- `lib/theme/`: Material 3 light and dark theme definitions.
- `lib/screens/`: dashboard, detail, editor, favorites, and settings screens.
- `lib/widgets/`: reusable cards, empty states, search fields, and stop rows.
- `lib/utils/`: formatting and shared constants.
- `lib/core/`: app-wide routes or dependency configuration if needed.

## Milestones

| Milestone | Deliverable |
| --- | --- |
| M1 - App shell and theme | Rename the package/app, configure Material 3 light/dark themes, and establish bottom navigation. |
| M2 - Offline data foundation | Add route and stop models plus shared-preferences repository with seed data. |
| M3 - Dashboard experience | Build searchable/filterable route cards, favorites, and polished empty states. |
| M4 - Route authoring | Add route create/edit flows and ordered stop management. |
| M5 - Route details and favorites | Add detail view, favorite toggling, delete confirmation, and persisted updates. |
| M6 - Settings and release polish | Add theme selection, responsive polish, tests, and final Android/web metadata. |

## Milestone Screenshots

- M1: `assets/screenshots/01-app-shell.png`
- M2: `assets/screenshots/02-routes-data.png`
- M3: `assets/screenshots/03-dashboard.png`
- M4: `assets/screenshots/04-route-editor.png`
- M5: `assets/screenshots/05-route-detail.png`
- M6: `assets/screenshots/06-settings.png`

## Verification

Each milestone:
- Run `flutter analyze` and require zero errors.
- Run `flutter test` and require all tests to pass.
- Run the web target and capture one real screenshot for the milestone state.
- Verify the changed behavior on the browser and the Android project configuration.

## Risks / Open Questions

- No live transit data or geolocation integration is requested; route times and stop information will be manual, offline notes.
- `shared_preferences` is suitable for a small personal route list but would need migration to SQLite or an API for large datasets or sync.
- The existing project and package names are from a rainwater calculator template and must be replaced in files, Android configuration, web metadata, and tests.
- Existing Android, web, and asset files may require targeted overwriting after approval; no existing files will be changed in this planning step.
