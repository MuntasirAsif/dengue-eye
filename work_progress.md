# Dengue Eye — Work Progress

Sources of truth:
- `mobile-app-implementation-guide.md` — backend API contract, screens, design tokens, acceptance checklist.
- `mobile_mockup.html` — visual reference (5-tab bottom nav, dark theme, layouts).

Backend: `https://dengue-api.sabbirrahman.com`
WebSocket: `wss://dengue-api.sabbirrahman.com/ws/reports`
Media base: `https://dengue-api.sabbirrahman.com` (resolve all relative paths against this)

---

## Total Plan

Build a Flutter mobile app (Android & iOS) for **field reporters** in Bangladesh. The app reads dengue risk and operational data; it must never call Claude, Anthropic, forecast workers, TTS generators, or local ML scripts directly.

### Functional scope
1. **Auth** — Email register/login (`/auth/register`, `/auth/login`), Google OAuth (`/auth/google` with `id_token`), forgot/reset password, token refresh (`/auth/refresh`), `/auth/me`. Tokens stored in secure storage. `Authorization: Bearer <access_token>` on every authenticated call.
2. **Report tab** — Camera capture + gallery picker, GPS, annotation, idempotency key (one per attempt), multipart upload to `POST /reports/upload`, live processing via WebSocket events (polling 2-3s fallback), final detail via `GET /reports/{id}`. Report actions: `notify-nearby`, `share-to-operations-feed`. No-image endpoint `POST /reports` is **planned**, not live.
3. **Map tab** — User location, bundled ward GeoJSON (preview only — backend is authoritative), recent reports from `/map/reports`, clusters from `/map/clusters`, forecast wards from `/forecast/geojson`. Tapping a report opens detail; tapping a ward opens summary. Filters: risk, days back, layer toggles.
4. **Intelligence tab** — Latest audio from `/analysis-audio/latest` (EN primary; BN only if `audio_status_bn == "ready"`), news from `/news` with audio, alerts from `/alerts`, AI campaign recommendations from `/campaigns` + `/campaigns/ai-suggested`.
5. **Campaigns tab** — Public discovery (`/operations/campaigns/public`), list (`/operations/campaigns`), create (`/operations/campaigns`), create from AI suggestion (`/operations/campaigns/from-ai-suggestion/{id}`), join-request, evidence photo upload, tasks, my campaigns (`/me/campaigns`).
6. **Me tab** — Profile from `/auth/me`, avatar upload to `/me/avatar`, my reports from `/me/reports`, activity from `/me/activity`, contributions from `/me/contributions`, my campaigns from `/me/campaigns`.

### Cross-cutting
- **Bottom nav** — 5 tabs (mockup order): Report, Intel, Map, Campaigns, Me. Built with `StatefulShellRoute.indexedStack`.
- **Design tokens** (per guide):
  - `bgMain #05090d`, `bgShell #141414`, `bgPanel #141414`, `bgPanelSoft #1e1e1e`, `bgCard #141414`
  - `borderSoft rgba(255,255,255,0.08)`, `borderPanel rgba(255,255,255,0.12)`
  - `textMain #f4f7fb`, `textMuted #9aa7b5`, `textSoft #6f7d8c`
  - `accent #34b27b`, `accentSoft rgba(52,178,123,0.12)`, `accentBorder rgba(52,178,123,0.28)`
  - Status: critical `#ef4444`, high `#fb923c`, moderate `#facc15`, low `#22c55e`, info `#22d3ee`, userLocation `#0ea5e9`
  - Card radius `8px`, primary button height `44-48px`.
- **Networking** — `retrofit` + `dio`; HTTPS only (`usesCleartextTraffic="false"`); `MediaUrlResolver` centralizes `https://dengue-api.sabbirrahman.com` prefixing.
- **Realtime** — one shared WebSocket connection; backoff 1s..30s; `ping` keep-alive; client filters events by `report_id` for the active submission.
- **State** — `flutter_riverpod ^2.6.1` with `StateNotifier`.
- **L10n** — ARB (en + vi) via `context.s`.
- **Platform** — Android permissions for camera/location/photos; iOS usage strings in `Info.plist`.

### Acceptance checklist (from guide §Mobile Acceptance Checklist)
- Production base = `https://dengue-api.sabbirrahman.com/api/v1`; WebSocket = `wss://dengue-api.sabbirrahman.com/ws/reports`.
- All relative media URLs resolved against `https://dengue-api.sabbirrahman.com`.
- Report flow requires GPS before submit.
- Camera + gallery both call `POST /reports/upload`.
- No-image report gated until `POST /reports` exists.
- Unique `Idempotency-Key` per submit attempt.
- Active report progress driven by WebSocket events matching the active `report_id`.
- Polling is fallback only.
- Final detail loaded via `GET /reports/{id}`.
- Bundled ward GeoJSON used for map display and preview only; backend is authoritative.
- Android Google OAuth sends `id_token` to `POST /auth/google`.

---

## Done

### Foundations
- Read full `mobile-app-implementation-guide.md` (1492 lines) and explored `lib/`.
- `lib/core/service/network/endpoints.dart` — production base `https://dengue-api.sabbirrahman.com/api/v1`, `mediaBase`, `wsBase`; all endpoint paths registered.
- `lib/core/service/network/dio_client.dart` — no forced JSON content-type; default `Accept: application/json`.
- `lib/core/service/network/interceptor/token_manager.dart` — new auth schema (`access_token`/`refresh_token`); refresh + request queue; skips auth-endpoint 401s; navigates to login on refresh failure; `extra['skipAuth']` support.
- `lib/core/service/cache/cache_service.dart` — `CacheKey.userId`, `CacheKey.userData`, `CacheKey.isLoggedIn`, `CacheKey.role` added.
- `lib/core/service/network/media_url_resolver.dart` — `MediaUrlResolver.resolve()` prefixes relative paths with media base. Used in `analysis_screen.dart`, `me_screen.dart`, `intelligence_screen.dart`, `map_screen.dart`.
- `lib/core/service/websocket/reports_web_socket_service.dart` — singleton, broadcast streams, backoff 1s..30s, ping/pong, lifecycle states.
- `lib/core/service/location/gps_service.dart` — `GpsService` + `GpsFix` with accuracy, permission states, settings deep-links.
- `lib/core/const/image.dart` — `AppImage.profileImage = 'assets/images/profile_image.png'`.
- `lib/core/providers/language_provider.dart` — broken `flutter_riverpod/legacy` import removed.
- `assets/images/profile_image.png` — valid 64×64 PNG, 150 bytes; registered in `pubspec.yaml`.
- **Bottom nav** — 5 tabs in guide order (Report, Intel, Map, Campaigns, Me) at `lib/src/feature/home/presentation/bottom_nav_bar/view/bottom_bav_bar.dart:69-95` (filename typo pending rename).

### Networking
- `lib/core/service/network/rest_client.dart` + regenerated `rest_client.g.dart` covering all guide-listed endpoints: auth, reports, map, forecast, intelligence, ops campaigns, me.
- Hand-written JSON models: `auth_user_model` (with `.g.dart`), `report_models`, `map_models`, `intelligence_models`, `campaign_models`, `me_models`.
- Every guide-required field is modeled (incl. `cbrsScore`, `spatialScore`, `temporalScore`, `clusterScore`, `epiScore` on `ReportDetailModel`; `homeWardNo`, `preferredWards`, `bio`, `publicProfileEnabled` on `AuthUserModel`).

### Routing
- `lib/core/routes/route_const.dart` — `register`, `processing`, `analysis`, `campaignDetail`, `createCampaign`, `campaignPhotos`, `reportDetail`, `forgotPassword`, `resetPassword` defined.
- `lib/core/routes/route_config.dart` + `part_of.dart` — 5 bottom branches (Report/Intel/Map/Campaigns/Me) plus top-level `/login`, `/register`, `/processing?id=`, `/analysis?id=`, `/campaigns/detail?id=`, `/campaigns/create`.

### Theme
- `lib/core/static/theme/...` — dark theme tokens per guide; `BuildContextExtension` (`context.color`, `context.textStyle`, `context.spacing`, `context.padding`) used across screens.
- All guide risk colors wired in `_Primitive` (`critical #ef4444`, `high #fb923c`, `moderate #facc15`, `low #22c55e`, `info #22d3ee`, `userLocation #0ea5e9`).
- `flutter_screenutil` configured (design 375×812, portrait locked).
- `main.dart` — `ScreenUtil` init, `SharedPreferences` init, `ProviderScope`, `MaterialApp.router`, `ThemeMode.dark` forced.

### Auth (per guide §Auth)
- `lib/src/feature/authentication/data/repository/auth_repository_impl.dart` — `HttpResponse` import from `package:retrofit/retrofit.dart`; all endpoints (login/register/google/refresh/me/logout/forgot).
- `lib/src/feature/authentication/domain/repository/auth_repository.dart` — interface fixed.
- `lib/src/feature/authentication/presentation/view_model/login_view_model.dart` — `AuthState` + `AuthNotifier` (login/register/google/logout/restoreSession); `loginViewModelProvider` shim for legacy form; `loginObscurePasswordProvider`, `loginRememberMeProvider` for UI state.
- `lib/src/feature/authentication/presentation/view/login/login_form.dart` — rewritten to use `authNotifierProvider`. "Forgot password?" → `/forgot-password`; "Create one" → `/register`.
- `lib/src/feature/authentication/presentation/view/login/login_screen.dart` — "Create account" link → `/register`.
- **Register screen** (`register_screen.dart` + `register_form.dart`):
  - Display name, email, password, confirm password, terms checkbox.
  - Validates: required + minLength(2) for name, email format, password ≥ 8 chars, confirm match, terms accepted.
  - Calls `AuthNotifier.register(email, password, displayName)`.
  - Success → `/report`; error → toast.
- `lib/src/feature/authentication/presentation/view/reset_password/reset_password_screen.dart` — exists.
- `lib/src/feature/authentication/presentation/view/change_password/change_password_screen.dart` — exists.

### Report tab (per guide §Report Tab)
- `lib/src/feature/report/presentation/view_model/report_view_model.dart` — `ReportSubmissionState` + `ReportViewModel` (pick image, GPS, idempotency key, WebSocket + polling fallback).
- `lib/src/feature/report/presentation/view/report_screen.dart` — camera + gallery capture, GPS, annotation, reporter name, step progress, ready summary, location card with accuracy + retry + open-settings, submit button with loading spinner.
- `lib/src/feature/processing/presentation/view/processing_screen.dart` — live timeline with all 7 lifecycle events (`report_queued` / `validating` / `processing` / `analyzing` / `completed` / `rejected` / `failed`), accepts `reportId` query param, shows short report ID in dev subtitle.
- `lib/src/feature/analysis/presentation/view/analysis_screen.dart` — CI/CBRS scores, tags, nearby intel, **Notify nearby** (`POST /reports/{id}/notify-nearby`) and **Share to operations** (`POST /reports/{id}/share-to-operations-feed`) actions; accepts `reportId` query param.
- `lib/src/feature/reports/data/repository/report_repository.dart` — image MIME detection for jpeg/png/webp, `source: "mobile_app"`, `client_ward_no` plumbing, idempotency key passed via header, polling timer 3s, full detail loader.
- WebSocket lifecycle fully covered: reconnect with backoff, ping/pong heartbeat, filter by active `report_id`, `_onWsEvent` handles all 7 event types.

### Map tab (per guide §Map Tab)
- `lib/src/feature/map/presentation/view/map_screen.dart` — `flutter_map` + CartoDB Light tiles, attribution, 4 layer toggles (reports / clusters / forecast / wards), risk + days-back filter UI, recenter button, `_SummaryBottomCard` / `_ReportBottomCard` / `_ClusterBottomCard` for selections.
- All 5 endpoints wired in `map_repository.dart`: `fetchReports`, `fetchClusters`, `fetchForecastGeojson`, `fetchForecastSummary`, `fetchForecastWards`.
- `lib/src/feature/map/data/model/map_models.dart` + `data/repository/map_repository.dart` + `domain/provider/map_repository_provider.dart`.

### Intelligence tab (per guide §Intelligence Tab)
- `lib/src/feature/intelligence/presentation/view/intelligence_screen.dart` — analysis card with EN audio, news feed with audio, AI-suggested campaigns list, `audioplayers` integration with media URL resolution.
- 3 of 4 primary endpoints rendered: `/analysis-audio/latest`, `/news`, `/campaigns/ai-suggested`.
- `lib/src/feature/intelligence/data/model/intelligence_models.dart` + `data/repository/intelligence_repository.dart` + `domain/provider/intelligence_repository_provider.dart`.

### Campaigns tab (per guide §Campaigns Tab)
- `lib/src/feature/campaigns/presentation/view/campaigns_screen.dart` — two-tab UI (Public / Mine) with sort + filter scaffolding, public list cards, "Join" action via `repo.requestJoin`.
- **Create campaign** (`create_campaign_screen.dart`) — form (title, description, objective, ward, location, dates, status, visibility, source), date pickers, submit to `repo.createCampaign`.
- **Campaign detail** (`campaign_detail_screen.dart`) — banner, title, location, description, objective, status badge, suggested actions chips, "Request to join" via `repo.requestJoin`, tasks list, photo strip, loading/error states.
- All 11 ops-campaign endpoints in REST client: `public`, list, detail, create, `from-ai-suggestion`, `join-request`, photos (upload/list/optimized/thumbnail), tasks (list/create/complete), plus `/me/campaigns`.
- `lib/src/feature/campaigns/data/model/campaign_models.dart` + `data/repository/campaigns_repository.dart` (includes `fetchCampaignSuggestions`, `fetchMyCampaignsBundle`, `uploadPhoto`, `createTask`, `completeTask`, `createFromAiSuggestion`) + `domain/provider/campaigns_repository_provider.dart`.

### Me tab (per guide §Me Tab)
- `lib/src/feature/me/presentation/view/me_screen.dart` — profile card, avatar picker + upload (`POST /me/avatar`), 6-box contribution stats grid, activity feed (up to 5 items), my-reports preview (4 items), created/joined/pending campaign counts, sign-out.
- Endpoints consumed: `GET /auth/me` (via auth state), `POST /me/avatar`, `GET /me/activity`, `GET /me/contributions`, `GET /me/reports` (via `ReportRepository`), `GET /me/campaigns` (via `CampaignsRepository`).
- `lib/src/feature/me/data/model/me_models.dart` + `data/repository/me_repository.dart` + `domain/provider/me_repository_provider.dart`.

### Shared widgets
- `lib/src/widgets/dengue/*.dart` — `DengueCard`, `DengueBadge`, `PrimaryButton`, `SecondaryButton`, `MetricBox`, `SectionLabel`, `TimelineItem`, `CampaignCard`, `ActivityItem`, `AudioPlayerWidget`, `StatsWidget`, `ActionTag`.

### Platform config
- `android/app/src/main/AndroidManifest.xml` — `INTERNET`, `ACCESS_NETWORK_STATE`, `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `CAMERA`, `READ_MEDIA_IMAGES`, `READ_EXTERNAL_STORAGE` (maxSdkVersion 32), `usesCleartextTraffic="false"`, label "Dengue Eye".
- `ios/Runner/Info.plist` — `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription`, `NSPhotoLibraryAddUsageDescription`, `NSLocationWhenInUseUsageDescription`, `NSLocationAlwaysAndWhenInUseUsageDescription`, `NSMicrophoneUsageDescription`.

### Dependencies
- `pubspec.yaml`:
  - `flutter_riverpod ^2.6.1` (pinned from 3.3.1 because v3 removed `StateNotifier`/`StateProvider`).
  - `dio ^5.7.0`, `path ^1.9.0` added as direct deps.
  - `geolocator`, `web_socket_channel`, `audioplayers`, `flutter_secure_storage`, `permission_handler`, `intl`, `http_parser`.
  - Dev: `build_runner`, `retrofit_generator`, `json_serializable`.

### Testing
- `test/widget_test.dart` — pure-Dart unit tests for `AppImage.profileImage`, `MediaUrlResolver.resolve` (absolute passthrough, relative prefixing, null/empty handling), and `BackendError.fromException` (JSON `message` parsing, status-fallback copy, connection-timeout message).
- `flutter analyze`: **0 errors**, 32 info-level style hints (pre-existing on `primitive.dart` and new screens).
- `flutter test`: **7/7 passed**.

---

## Undone

Audit date: post-`BackendError` helper + hygiene pass. All 58 items from the prior audit are addressed except for the v2 / open-question items below.

### Resolved since previous audit (now under "Done")

- **#54 (extended)** — Added 2 more widget smoke tests: `ForgotPasswordScreen` (renders 'Forgot Password' / "Forgot your password? We'll help you reset it." / 'Email' / 'Send reset link' / 'Sign in') and `RegisterScreen` (renders 'Display name' / 'Email' / 'Password' / 'Confirm password' / 'Create account' / 'Already have an account?'). Test file is now 15/15 passing.

### Still open

- **#28** — `/campaigns` (non-AI variant) now surfaced in the Intel screen as a "Community campaigns nearby" section above the AI suggestions. The existing `_SuggestionCard` got a `showCreateCta` flag (default `true`); the community list renders with `showCreateCta: false` and an "Open campaign" `SecondaryButton` that pushes to `RouteConst.campaignDetail`. AI section relabelled to "AI campaign suggestions" for clarity. `_communityCampaignsProvider` is a new `FutureProvider` over `intelligenceRepositoryProvider.fetchCampaignSuggestions` and is invalidated by the same pull-to-refresh as the AI list.
- **#37** — Photo optimized + thumbnail endpoints not called; the carousel only consumes the bulk `/photos` list response. (Deferred — bulk list already returns enough fields.)
- **#44** — Edit-profile UI is live. New `EditProfileScreen` (`lib/src/feature/me/presentation/view/edit_profile_screen.dart`) lets the user change `bio`, `home_ward_no`, `preferred_wards` (multi-select from `wardLookupProvider`), `public_profile_enabled` (Switch), and `operational_role_label`. Wired through new `@POST(Endpoints.me) updateMe(...)` on `RestClient` (regenerated `rest_client.g.dart`), new `AuthRepository.updateMe(Map<String, dynamic>)` + `AuthNotifier.updateProfile(...)` that persists the new `AuthUserModel` and re-saves `userData` to cache. Route is `RouteConst.meEdit = '/me/edit'` with `rightToLeft` transition; the `Me` screen now shows an "Edit" link in the `_ProfileCard` header that pushes it. `_ProfileCard` is also rendered unconditionally (previously gated on at least one field being non-null) so the Edit link is reachable from a brand-new account. Analyzer is clean, 16/16 tests passing (including a new `EditProfileScreen` widget test that overrides `authNotifierProvider` with a `_FakeAuthNotifier` pre-seeded with a populated `AuthUserModel` and `wardLookupProvider` with one fake ward).
- **#51** — Mockup vs guide color divergence. Current Flutter theme follows the guide's palette; mockup accent (`#34b27b`) / status colors are not yet applied. Decide which is canonical and align.
- **#52** — Localization removed entirely (per user request). The app is single-locale, English-only, strings are hardcoded in screens. See the L10n-resolved entry below for details.
- **#53** — Resolved. Deleted 7 unused design tokens from `_Primitive` (`bgPanel`, `bgCard`, `statusRedBorder`, `statusAmberBorder`, `statusBlueBorder`, `statusGreenBorder`, `neutral90`). Analyzer now reports `No issues found!`.
- **#54** — Resolved. `WardLookup` got a `visibleForTesting` `fromFeatures` factory; `parseGeoJson` is now wrapped in a try/catch and returns `const []` for malformed input. Added 5 `WardLookup` tests: feature count, non-Polygon filter, malformed input, point-in-polygon, ward-number lookup. **Added 3 widget-level tests** that boot `LoginScreen` / `ForgotPasswordScreen` / `RegisterScreen` in a `ProviderScope` with overrides for `sharedPreferencesProvider` (real `SharedPreferences` via `setMockInitialValues`), `authRepositoryProvider` (fake `AuthRepository`), and `secureTokenStoreProvider` (fake `SecureTokenStore` whose storage is never touched because every method is overridden). Each test wraps the screen in `ScreenUtilInit` + `MaterialApp` with the active dark theme and asserts the form's static text renders. Test file is now 15/15 passing. Analyzer is clean.

### Resolved since previous audit (now under "Done")

- **#52** — Localization completely removed. Deleted `lib/core/gen/l10n/` (ARB files + generated `app_localizations*.dart`), `lib/core/static/extensions/localization_extension.dart`, and `lib/core/providers/language_provider.dart`. Removed the `LibCoreGenL10nGen` class from `lib/core/gen/assets.gen.dart`. Stripped the `locale` / `supportedLocales` / `localizationsDelegates` from `MaterialApp.router` in `main.dart`. Replaced the 5 `context.s.X` references in `login_screen.dart` ('Sign in' / 'Log in to your account' / "Don't have an account?" / 'Create account' / 'Or'), the 2 in `forgot_password_screen.dart` ('Forgot Password' / "Forgot your password? We'll help you reset it."), and the 1 in `reset_password_screen.dart` ('Reset Password') with hardcoded English literals. The widget test no longer wires `S.localizationsDelegates`. `intl` stays in `pubspec.yaml` (still used for `DateFormat` etc.). Analyzer is clean, 13/13 tests passing.
- **#54** — Smoke widget test for the rest of the app (real `RestClient` flows). Pending a `dio` stubbing helper.
- **#55** — Android `applicationId` and signing config for release builds. Verify `com.sabbirrahman.dengueeye`.

### Resolved since previous audit (now under "Done")

- **#56** — `BackendError.fromException` wired into `login_view_model` (login/register/google), `password_recovery_view_model` (forgot/reset), `create_campaign_screen`, `me_screen` avatar upload, and all `AsyncValue.error` builders in `me_screen`, `my_campaigns_screen`, `campaigns_screen`, `campaign_detail_screen`, `intelligence_screen`. Report submit keeps its dedicated `ReportErrorMessages.forSubmit` (richer per-reason copy).
- **#53** — All `unnecessary_underscores` on `campaigns_screen`, `campaign_detail_screen`, `my_reports_screen`, `me_screen`, `map_screen` collapsed to Dart 3 wildcards. Unused `_placeholderPointsFor` and `_findWardByNameFromLookup` removed from `map_screen.dart`. Dead `if (bounds == null) return;` and `if (id == null) return;` checks removed. Unused `CampaignsRepositoryProvider` import removed from `my_campaigns_screen.dart`. Analyzer is now 0 errors, 0 info, 7 pre-existing `unused_field` warnings on `primitive.dart` design tokens.
- **Avatar cache-busting** — After uploading a new avatar via `POST /me/avatar`, the auth state is refreshed via `restoreSession()`. But `CachedNetworkImage` caches by URL, and the avatar URL is based on the user ID (unchanged after re-upload), so the old cached image persisted. Fixed by adding an `_avatarVersion` counter in `_MeScreenState` that increments after each successful upload, appended as `?_v=N` query param to the avatar URL in `me_body.dart`. This forces `CachedNetworkImage` to fetch the fresh image. Analyzer clean.

### Resolved since last audit (now under "Done")

- **#1** Secure token storage (`SecureTokenStore` over `flutter_secure_storage`).
- **#2** Google OAuth (`google_sign_in` + `String.fromEnvironment` client IDs).
- **#3** UUID idempotency (`uuid ^4.5.1`).
- **#4** Bundled ward GeoJSON + point-in-polygon lookup; `/forecast/geojson` rendered.
- **#5-7, #9-11** Map: user-location marker, recenter-to-GPS, drilldown to detail, bbox refetch, 5-tier risk chips, 3-option days chips, `userLocation` color on extension.
- **#8** `/forecast/geojson` consumed by `MapScreen`.
- **#12-22** Report: `reporter_phone` field, 8 MB pre-upload size check, `ReportViewModel.reset()` on "Send another", WS `connect()` idempotency guard, `cancelPoller()` + global WS connect in `main.dart`, global-events stream, "Open on map" action, report ID in analysis dev subtitle, orphaned `reports_screen.dart` deleted.
- **#23-27, #29** Intel: BN audio gate, convert-suggestion CTA, alerts section, `structuredPayload` on `AnalysisAudioItem`, risk-level badge mapping, audio scrubber + duration.
- **#30-36** Campaigns: lat/lng in create form, `archived` status, evidence photo upload (type/caption/taken_at), task create/complete, sort selector chips, join-message dialog, 5-section Mine tab.
- **#38-43** Me: `restoreSession()` after avatar upload, `_ProfileCard` with bio/home-ward/preferred-wards/public-profile, full My Campaigns screen (5 sections), full My Reports screen (status + risk filters + pagination), paginated activity feed, 12-field stats grid in 4 rows of 3.
- **#44** Edit-profile UI: `EditProfileScreen` (bio, home_ward_no, preferred_wards multi-select, public_profile_enabled switch, operational_role_label). New `@POST /auth/me` on `RestClient`, `AuthRepository.updateMe` + `AuthNotifier.updateProfile`, route `RouteConst.meEdit = '/me/edit'`, "Edit" link in `_ProfileCard` header. `AuthUserModel` now backs a `copyWith`-less `updateProfile` that re-saves `userData` cache.
- **#45** `AGENTS.md` refreshed (5-tab nav, current base URL, `BackendError` referenced, real feature structure).
- **#46** `bottom_bav_bar.dart` → `bottom_nav_bar.dart` rename + import updates.
- **#47** `AppImage.profileImage` path already correct (`'assets/images/profile_image.png'`).
- **#48, #54** `test/widget_test.dart` real smoke tests: `AppImage`, `MediaUrlResolver`, `BackendError` (3 cases). 7/7 passing.
- **#49** Empty `core/theme/extension/color_extension/` and `text_extension/` directories removed.
- **#57** `README.md` rewritten with stack, features, env, commands, layout, conventions.
- **#58** `flutter_riverpod` pin (^2.6.1) noted in `AGENTS.md` ("v3 removed `StateNotifier`/`StateProvider`").

---

## Quick commands

```
flutter analyze                # static analysis
flutter test --timeout 30s     # run tests
flutter run                    # run on device/emulator
dart run build_runner build --delete-conflicting-outputs   # regenerate retrofit client
fluttergen                     # regenerate core/gen/assets.gen.dart
```

---

## Source files for the next session

- API contract + acceptance checklist: `D:\StudioProjects\dengue_eye\mobile-app-implementation-guide.md`
- Design reference: `D:\StudioProjects\dengue_eye\mobile_mockup.html`
- Progress tracker: `D:\StudioProjects\dengue_eye\work_progress.md` (this file)
- Agent notes: `D:\StudioProjects\dengue_eye\AGENTS.md`
