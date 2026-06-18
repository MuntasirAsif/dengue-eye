# dengue_eye

A Flutter field-reporting app for dengue surveillance in Bangladesh. Designed
for community health workers and field reporters who capture breeding-site
photos, see nearby risk on a map, and run community awareness campaigns.

Backend lives at `https://dengue-api.sabbirrahman.com/api/v1/`. The design
reference is `mobile_mockup.html` at the repo root.

## Features (5 bottom-nav tabs)

- **Report** — camera-first capture, GPS fix with bundled ward lookup, free-text
  annotation, optional reporter phone, idempotent upload via UUID, 8 MB
  pre-upload size check.
- **Intel** — latest analysis audio (EN + BN), AI news feed, alerts, AI-suggested
  campaigns with one-tap "create from suggestion".
- **Map** — Leaflet (CartoDB light), risk markers, ward polygons, user-location
  marker, 5-tier risk filter, 3-option days-back filter, bbox-based refetch,
  drilldown to report detail.
- **Campaigns** — public list, sort by newest/nearest/priority, evidence photo
  upload (type/caption/taken_at), task create/complete, join with message,
  archived status, "Mine" tab with 5 sections (created/managed/joined/pending/
  rejected).
- **Me** — profile with bio/home-ward/preferred-wards/public-profile flags,
  12-field stats grid, paginated activity, full **My Reports** screen with
  status + risk filters, full **My Campaigns** screen.

Plus standalone screens: **Processing** (WebSocket timeline), **Analysis**
(CI/CBRS scores + recommended actions + "Open on map"), **Report Detail**
(wraps Analysis), **Campaign Create / Detail**, **My Reports**, **My Campaigns**.

## Stack

- Flutter (Material 3), Dart 3
- `flutter_riverpod` for state (no `legacy.dart`)
- `go_router` with `StatefulShellRoute.indexedStack`
- `dio` + `retrofit` for REST; generated client in `rest_client.g.dart`
- `web_socket_channel` for the reports WebSocket
- `flutter_secure_storage` for tokens; `shared_preferences` for non-sensitive prefs
- `flutter_screenutil` (375×812 design size, portrait locked)
- No l10n — single-locale (English), strings are hardcoded in screens.
- Google OAuth via `google_sign_in`; UUIDs via `uuid`

## Getting started

```sh
flutter pub get
Use the existing .env file:
APK:
flutter build apk --release --dart-define-from-file=.env
App Bundle:
flutter build appbundle --release --dart-define-from-file=.env
Run directly:
flutter run --release --dart-define-from-file=.env
changed
fluttergen                                                # if assets changed
flutter run                                               # device or emulator
```

### Required environment

`google_sign_in` needs the OAuth client IDs. Pass them at build/run time:

```sh
flutter run \
  --dart-define=GOOGLE_ANDROID_CLIENT_ID=... \
  --dart-define=GOOGLE_SERVER_CLIENT_ID=...
```

Both are read in `lib/src/feature/authentication/data/service/google_auth_service.dart`
via `String.fromEnvironment`. The app still runs without them — only the Google
button is disabled.

## Commands

| Command | Purpose |
| --- | --- |
| `flutter analyze` | static analysis (`flutter_lints` defaults) |
| `flutter test` | unit + widget tests (live-network tests are excluded) |
| `flutter run` | launch on device/emulator |
| `dart run build_runner build --delete-conflicting-outputs` | regenerate `rest_client.g.dart` |
| `fluttergen` | regenerate `core/gen/assets.gen.dart` if assets change |

## Layout

```
lib/
  core/
    routes/            # go_router config + custom transitions
    service/
      network/         # dio + retrofit + BackendError + MediaUrlResolver
      cache/           # CacheService (prefs) + SecureTokenStore (secure)
      geo/             # WardLookup (point-in-polygon)
      location/        # GpsService
      websocket/       # ReportsWebSocketService
    static/theme/      # ACTIVE theme system (BuildContextExtension)
    providers/         # shared providers
  src/feature/
    analysis/  authentication/  campaigns/  home/  intelligence/
    map/  me/  processing/  report/  splash/
    reports/              # SHARED data + domain (used by report/ and me/)
```

## Conventions

- Follow `data/domain/presentation/` per feature; the `reports/` data layer is
  shared and consumed by both `report/` and `me/`.
- Use `context.color`, `context.textStyle`, `context.spacing` from the active
  theme extension — never hard-code colors or paddings.
- Errors from `Dio` should be unwrapped with `BackendError.fromException(e)`
  before showing to the user.
- Static file URLs from the backend (`/static/uploads/...`) must be absolutized
  via `MediaUrlResolver.resolve`.
- The reports WebSocket is a singleton; `connect()` is idempotent.
- `work_progress.md` tracks what's done; update it after finishing a chunk.

See `AGENTS.md` for the full agent-facing architecture and constraints.
