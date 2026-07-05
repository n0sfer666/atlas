# Atlas — World Data Dashboard

A data-rich, responsive and accessible dashboard built with **Flutter** (one codebase for web and mobile). It explores world country statistics through summary metrics, a population-by-region chart, and a searchable / sortable data table.

> Built as a focused **middle+ Flutter demo** — clean layered architecture, Riverpod state management, accessibility, resilient data loading, and a tested UI.

**Live demo:** https://n0sfer666.github.io/atlas/

## Highlights

- **Data-rich UI** — KPI cards, a population-by-region bar chart (`fl_chart`), and a sortable data table over ~250 countries.
- **Responsive** — one layout adapts from phone (card list) to tablet/desktop (data table) via width breakpoints.
- **Accessible** — semantic labels on metrics, a screen-reader text alternative for the canvas chart, focus-friendly controls, and Material 3 light/dark themes.
- **Resilient data layer** — network-first with an offline fallback: it fetches the dataset over HTTP and, if that fails, transparently loads a bundled snapshot, so the app always renders.
- **Deep-linkable detail** — every country has its own route (`/country/:code`) via `go_router`.
- **Tested** — unit tests for parsing, filtering/sorting, aggregation and the repository fallback; a test that validates the shipped dataset; widget tests for rendering, live filtering and accessibility semantics.

## Architecture

Feature-first, layered, one responsibility per file:

```
lib/
├── app/                      # MaterialApp, theme, router, theme controller
├── core/
│   ├── format/               # number / area / density formatting
│   └── responsive/           # breakpoints + BuildContext extension
└── features/countries/
    ├── domain/               # entities, repository interface, aggregations
    ├── data/                 # DTO parsing, remote + local data sources, repository
    ├── application/          # Riverpod providers, controllers, filter logic
    └── presentation/         # pages + widgets
```

- **State:** Riverpod 3 — `AsyncNotifier` for loading, `Notifier` for filter/theme, and derived `Provider`s for the filtered list, region stats and summary (computed off a single source of truth).
- **Data flow:** UI → providers → `CountriesRepository` (interface) → remote source (`http`) with a bundled-asset fallback. The domain layer imports neither Flutter nor `http`, which keeps it trivially testable.
- **Pure logic** (filter, sort, aggregation, formatting) lives in plain Dart and is unit-tested without any widget or network dependency.

## Data

The dataset ships as a bundled JSON snapshot (`assets/countries.json`, ~250 countries) so the demo is fully self-contained and works offline. The repository still tries a remote copy first over HTTP, demonstrating real async/error handling, and falls back to the snapshot on any failure. Flag images are served from [flagcdn.com](https://flagcdn.com). No API keys, no backend.

## Tech stack

Flutter 3.44 · Dart 3.12 · Riverpod · go_router · fl_chart · http · intl · `very_good_analysis` (strict lints, `strict-casts` / `strict-raw-types`).

## Running locally

```bash
flutter pub get
flutter run -d chrome      # or any connected device
```

Quality gates (also enforced in CI):

```bash
flutter analyze            # 0 issues
flutter test               # unit + widget tests
flutter build web --release
```

## Deployment

On push to `main`, GitHub Actions (`.github/workflows/deploy.yml`) runs `analyze` + `test`, builds the web release, and publishes it to GitHub Pages.
