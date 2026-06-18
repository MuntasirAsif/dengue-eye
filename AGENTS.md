# dengue_eye — agent instructions

## Design source of truth

`mobile_mockup.html` at repo root is the canonical design reference. It specifies a dengue field-reporting app for **field reporters** in Bangladesh:

**Bottom nav (5 tabs):** Report (camera) · Intel · Map · Campaigns · Me

**Screens:** Report (camera-first capture + GPS + annotation), Processing (WebSocket live timeline), Analysis (CI/CBRS scores, tags, nearby intel), Intelligence (audio narration + AI news + alerts + campaign recs), Map (Leaflet CartoDB light tiles, risk markers, ward polygons, GPS user location), Campaigns (join/create community drives + evidence photos + tasks), Me (profile, stats, activity, my reports, my campaigns).

**API endpoints** (all under `/api/v1/`):
- `POST /reports/upload` — multipart form, `Idempotency-Key: <uuid>` header
- `GET /reports/{id}/status`, `GET /reports/{id}`, `GET /reports/{id}/nearby?radius=500`
- `POST /reports/{id}/notify-nearby`, `POST /reports/{id}/share-to-operations-feed`
- `ws://.../ws/reports` — WebSocket for live processing events (per-report and global)
- `GET /intelligence/analysis-audio/latest`, `GET /news?limit=20`, `GET /alerts`
- `GET /campaigns?limit=20`, `GET /campaigns/{id}`, `POST /campaigns`, `GET /campaigns/{id}/photos`, `POST /campaigns/{id}/photos`, `GET /campaigns/{id}/tasks`, `POST /campaigns/{id}/tasks`, `POST /campaigns/{id}/tasks/{taskId}/complete`, `GET /campaigns/me`, `GET /campaigns/ai-suggested?limit=20`, `POST /campaigns/ai-suggested/{id}/create`
- `GET /map/reports`, `GET /forecast/geojson`, `GET /forecast/wards`, `GET /forecast/summary`, `GET /map/clusters`
- `GET /me/reports`, `GET /me/activity`, `GET /me/contributions`, `GET /me/avatar`, `POST /me/avatar`
- Static files: `/static/uploads/...` — use `MediaUrlResolver.resolve` to absolutize

**Implemented (per `work_progress.md`):**
- All 5 bottom-nav screens match the mockup functionality
- 7+ standalone screens (processing, analysis, campaign detail/create, my reports, my campaigns, report detail)
- Token storage on `flutter_secure_storage`, Google OAuth sign-in, UUID idempotency, 8 MB pre-upload check
- WebSocket guarded against re-open; global events (`breeding_signal_updated`, `forecast_refresh_*`, `intelligence_generation_completed`) exposed via `globalEvents` stream
- Bundled ward GeoJSON + point-in-polygon lookup; map bbox refetch, risk-tier + days-back filters, drilldown to report detail
- Report: phone field, size guard, `reset()` on "Send another", "Open on map" action
- Campaigns: lat/lng in create, evidence photo upload (type/caption/taken_at), task create/complete, sort selector, join-message dialog, archived status, separate rejected/managed in Mine
- Intel: BN audio gate, convert-suggestion CTA, alerts section, `structured_payload`, risk-level badge, audio progress/scrubber
- Me: avatar upload with cache-busting (`_avatarVersion` counter → `?_v=N` query param), bio/home-ward/preferred-wards/public-profile rendering, My Campaigns 5 sections, My Reports full screen with filters + pagination, paginated activity, 12-field stats grid
- Hygiene: typo file renames, empty theme extension dirs removed, real widget test, README, `BackendError` helper

## Commands

- `flutter analyze` — static analysis (uses `flutter_lints` defaults, no custom rules)
- `flutter test` — runs tests (real smoke test for `AppImage` + `MediaUrlResolver`; live-network tests excluded)
- `flutter run` — runs on device/emulator (Google OAuth client IDs are loaded from `.env`; use `--dart-define-from-file=.env` or add them manually with `--dart-define=GOOGLE_ANDROID_CLIENT_ID=... --dart-define=GOOGLE_SERVER_CLIENT_ID=...`)
- `dart run build_runner build --delete-conflicting-outputs` — regenerate retrofit client (`rest_client.g.dart`) if editing `rest_client.dart`
- `fluttergen` — regenerate `core/gen/assets.gen.dart` if assets change

## Architecture

- **State**: flutter_riverpod v3; `StateNotifier`/`StateProvider` allowed; no `legacy.dart`
- **Routing**: go_router with `StatefulShellRoute.indexedStack` for bottom nav; routes in `core/routes/route_config.dart` (part of `part_of.dart`); custom transition pages in `custom_transition_page.dart`
- **Networking**: retrofit (generated client) + dio; token refresh interceptor in `core/service/network/interceptor/token_manager.dart`; `Api.call` helper wraps responses. `BackendError` (`core/service/network/backend_error.dart`) maps `DioException` to user-friendly messages. Base URL = `Endpoints.baseUrl` in `endpoints.dart`
- **Cache**: `CacheService` over SharedPreferences for non-sensitive prefs; `SecureTokenStore` (over `flutter_secure_storage`) for `accessToken`/`refreshToken` only. Both providers must be initialized in `main()` via `overrideWithValue`
- **Theme**: the **active** system is in `core/static/theme/` — uses `BuildContextExtension` getters (`context.color`, `context.textStyle`, `context.spacing`, etc.), `$LightThemeData`/`$DarkThemeData` classes, and `part` files under `src/part/`. The older `core/theme/` is unused in main; do NOT add to it
- **Responsive**: flutter_screenutil (design size 375×812), portrait locked
- **L10n**: none — all user-facing strings are hardcoded English in the screens. The app is single-locale.
- **Entrypoint**: `main.dart` — initializes ScreenUtil, SharedPreferences, locks portrait, wraps in `ProviderScope`, uses `MaterialApp.router`. `ThemeMode.dark` is forced. WebSocket is connected once in `_MyAppState.initState` via post-frame callback
- **Reports WebSocket**: `ReportsWebSocketService` (`core/service/websocket/reports_web_socket_service.dart`) is a singleton; `connect()` is idempotent (rejects if already connected/connecting); `events` is per-report, `globalEvents` is for app-wide signals (no `report_id`); ping/pong every 25s with exponential reconnect (1s→30s cap)

## Feature structure

```
lib/src/feature/
  analysis/         # CI/CBRS/visual evidence + recommended actions
  authentication/   # login, register, forgot/reset password, Google OAuth
  campaigns/        # public list, detail, create, evidence photos, tasks
  feed/             # legacy home-services screen (orphaned — see "Known issues")
  home/             # bottom_nav_bar (5 tabs)
  intelligence/     # latest analysis-audio, news, alerts, campaign recs
  map/              # Leaflet map + report detail shell
  me/               # profile, stats, activity, my reports, my campaigns
  processing/       # WebSocket timeline
  report/           # camera + GPS + annotation + size guard
  splash/           # auth bootstrap
lib/src/feature/reports/  # data + domain (model + repository + provider) — SHARED
```

Each feature follows `data/domain/presentation/` (model + repository + provider + view). `reports/` is shared because both `report/` and `me/` consume it.

## Known issues / cleanup still pending

- `circle_percent_indicator_widget.dart` — stub with TODO (unused)
- `feed_screen.dart` — orphaned home-services mockup screen (not in router)
- `lib/src/feature/feed/` — orphaned home-services feature dir
- Mockup's dark green accent (`#34b27b`) and status colors (`#d66b5f`, `#caa76a`, `#6f9fb8`, `#6ba67e`) not yet reflected in current Flutter theme extensions
- `work_progress.md` should be updated after each major feature chunk
