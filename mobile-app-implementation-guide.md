# DengueEye Mobile App Implementation Guide

This is the current backend-mobile handoff for building the DengueEye mobile app.

The mobile app should call the DengueEye backend only. It must not call Claude, Anthropic, forecast workers, TTS generators, or local ML scripts directly.

## Production Connection

Use these values in the mobile API configuration:

```text
API_HOST=https://dengue-api.sabbirrahman.com
API_BASE_URL=https://dengue-api.sabbirrahman.com/api/v1
REPORTS_WEBSOCKET_URL=wss://dengue-api.sabbirrahman.com/ws/reports
```

All API endpoints below are shown as versioned paths under `API_BASE_URL`.

Example:

```text
GET /auth/me
```

means:

```text
GET https://dengue-api.sabbirrahman.com/api/v1/auth/me
```

Media URLs returned by the backend are often relative paths such as `/audio/news/{id}_en.wav` or `/api/v1/reports/{id}/thumbnail`. Resolve all relative media paths against `API_HOST`.

Example:

```text
/audio/news/abc_en.wav
```

becomes:

```text
https://dengue-api.sabbirrahman.com/audio/news/abc_en.wav
```

Authenticated requests must send:

```http
Authorization: Bearer <access_token>
```

## App Shape

Primary mobile tabs:

1. **Report**
   - Core app flow.
   - Capture live camera image or choose from gallery.
   - Always capture user latitude and longitude.
   - Submit report with an idempotency key.
   - Show live backend progress through WebSocket events.
   - Fetch and display final generated report analysis.

2. **Map**
   - Show user location.
   - Draw bundled ward GeoJSON.
   - Show recent report markers, clusters, forecast ward risk, and hotspots.
   - Tapping a report opens report detail.
   - Tapping a ward opens ward risk/forecast summary.

3. **Intelligence**
   - Latest operational analysis audio first.
   - AI news feed with audio.
   - Generated campaign recommendations with suggested actions.

4. **Campaigns**
   - Browse public active campaigns.
   - Join/request to join campaigns.
   - Create manual campaigns.
   - Convert AI-generated suggestions into operational campaigns.
   - Upload campaign evidence photos.

5. **Me**
   - Profile.
   - Avatar.
   - My reports.
   - My activity.
   - My contribution stats.
   - My campaigns.

## Auth

Store `access_token` and `refresh_token` securely on device. Use secure storage, not plain local storage.

### Register With Email

```http
POST /auth/register
Content-Type: application/json
```

Send:

```json
{
  "email": "user@example.com",
  "password": "StrongPass123!",
  "display_name": "Sabbir"
}
```

Receive:

```json
{
  "access_token": "...",
  "refresh_token": "...",
  "token_type": "bearer",
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "display_name": "Sabbir",
    "avatar_url": null,
    "avatar_thumbnail_url": null,
    "auth_provider": "email",
    "role": "user",
    "created_at": "...",
    "is_verified": false,
    "bio": null,
    "home_ward_no": null,
    "preferred_wards": [],
    "public_profile_enabled": false,
    "operational_role_label": null
  }
}
```

### Login With Email

```http
POST /auth/login
Content-Type: application/json
```

Send:

```json
{
  "email": "user@example.com",
  "password": "StrongPass123!"
}
```

Receive the same token response as register.

### Refresh Token

```http
POST /auth/refresh
Content-Type: application/json
```

Send:

```json
{
  "refresh_token": "..."
}
```

Receive:

```json
{
  "access_token": "...",
  "token_type": "bearer"
}
```

If refresh fails, clear local auth state and show login.

### Current User

```http
GET /auth/me
Authorization: Bearer <access_token>
```

Receive the current user payload.

### Logout

```http
POST /auth/logout
Authorization: Bearer <access_token>
```

Receive:

```json
{
  "status": "ok"
}
```

The backend does not currently blacklist refresh tokens. The app should still clear local tokens after logout.

## Google OAuth

Use the mobile platform Google Sign-In SDK. The mobile app signs in with Google, receives a Google `id_token`, then sends that token to DengueEye.

```http
POST /auth/google
Content-Type: application/json
```

Send:

```json
{
  "id_token": "google_id_token_from_mobile_sdk"
}
```

Receive the same token response as register/login.

### Android Google OAuth Setup

1. Create or open the DengueEye Google Cloud project.
2. Configure the OAuth consent screen.
3. Create an Android OAuth client.
4. Set the Android package name to the mobile app package, for example:

```text
com.sabbirrahman.dengueeye
```

5. Add the app signing fingerprints:
   - Debug SHA-1 and SHA-256 for local development.
   - Release SHA-1 and SHA-256 for Play Store/release builds.

6. Set backend environment:

```text
GOOGLE_ANDROID_CLIENT_ID=<android-client-id>.apps.googleusercontent.com
```

The backend accepts any configured Google client ID from:

```text
GOOGLE_WEB_CLIENT_ID
GOOGLE_ANDROID_CLIENT_ID
GOOGLE_IOS_CLIENT_ID
```

7. In the Android app, use Google Sign-In to request an ID token, then call `POST /auth/google`.

Important:

- Send the Google `id_token`, not the Google access token.
- If backend returns `invalid_google_audience`, the Android OAuth client ID is missing or does not match the app token audience.
- If backend returns `google_client_id_not_configured`, production backend env is missing the required Google client ID.

## Report Tab

Reporting is the core app experience. It must feel live, direct, and reliable on mobile.

Every report must include:

- Current latitude: `lat`
- Current longitude: `lng`
- `source`, normally `mobile_app`
- `Idempotency-Key`, generated once per submit attempt

The app should support both:

- Live camera capture.
- Gallery image selection.

The app should also be designed for no-image reporting, but that backend endpoint is planned work and is not live yet.

### Report UX Flow

1. Ask for location permission.
2. Ask for camera/gallery permission only when image capture is used.
3. Read current GPS and show accuracy.
4. Optionally preview ward locally using bundled GeoJSON.
5. Let user enter a short note.
6. Create an idempotency key.
7. Connect or keep connected to `REPORTS_WEBSOCKET_URL`.
8. Submit report.
9. Show live progress timeline from WebSocket events.
10. Poll status only as fallback.
11. When `report_completed` arrives, fetch full report detail.
12. When `report_rejected` or `report_failed` arrives, show the reason and let user retry with a new idempotency key.

Recommended timeline labels:

```text
Queued
Checking evidence
Locating ward
Analyzing risk
Generating report
Complete
```

### Existing Live API: Image Report Upload

This endpoint exists today and requires an image.

```http
POST /reports/upload
Authorization: Bearer <access_token>
Idempotency-Key: <uuid-generated-on-device>
Content-Type: multipart/form-data
```

Send multipart fields:

```text
image: jpeg/png/webp file from live camera or gallery
lat: "23.780887"
lng: "90.279237"
annotation: "Standing water near school drain"
reporter_name: "Sabbir"
reporter_phone: "optional"
source: "mobile_app"
```

Receive:

```json
{
  "report_id": "uuid",
  "status": "queued",
  "idempotent_replay": false,
  "message": "Report accepted and queued for analysis"
}
```

Allowed image MIME types:

```text
image/jpeg
image/png
image/webp
```

Allowed suffixes:

```text
.jpg
.jpeg
.png
.webp
```

Maximum image size follows backend `REPORT_MAX_IMAGE_MB`, currently default `8 MB`.

Validation errors:

```json
{
  "status": "rejected",
  "reason": "invalid_file_type"
}
```

```json
{
  "detail": ["Invalid latitude: field is required"]
}
```

Idempotency behavior:

- Repeating the same request with the same `Idempotency-Key` returns the same `report_id`.
- Reusing the same key with different report payload can return `409`.
- Generate a new idempotency key for every new submit attempt.

### Planned Backend Work: No-Image Report

This endpoint is required for the mobile product, but the current backend does not implement it yet.

```http
POST /reports
Authorization: Bearer <access_token>
Idempotency-Key: <uuid-generated-on-device>
Content-Type: application/json
```

Send:

```json
{
  "lat": 23.780887,
  "lng": 90.279237,
  "annotation": "Standing water seen beside the school drain",
  "report_type": "standing_water",
  "client_ward_no": "Ward No-16",
  "source": "mobile_app"
}
```

Expected response:

```json
{
  "report_id": "uuid",
  "status": "queued",
  "idempotent_replay": false,
  "message": "Report accepted and queued for analysis"
}
```

Expected behavior:

- `lat` and `lng` are required.
- Backend performs authoritative ward lookup from GPS.
- `client_ward_no` is only a preview hint from bundled mobile GeoJSON.
- Backend should broadcast the same lifecycle events as image reports.
- Final detail should clearly show that this was a no-image report and should omit image URLs.

Until this endpoint exists, mobile must use `POST /reports/upload` for live backend submissions.

### Report Status

Use this for initial hydration and polling fallback.

```http
GET /reports/{report_id}/status
```

Receive:

```json
{
  "report_id": "uuid",
  "status": "completed",
  "ward": "Ward No-16",
  "risk_tier": "high",
  "vision_score": 0.82,
  "ai_result": {
    "site_detected": true,
    "site_type": "drain",
    "ci_score": 82,
    "confidence": 0.87
  },
  "rejection_reason": null,
  "processing_error": null,
  "image": {
    "url": "/api/v1/reports/{id}/image",
    "thumbnail_url": "/api/v1/reports/{id}/thumbnail",
    "width": 1280,
    "height": 960,
    "size_bytes": 421000
  },
  "created_at": "2026-05-15T10:00:00Z",
  "updated_at": "2026-05-15T10:00:08Z",
  "processed_at": "2026-05-15T10:00:08Z"
}
```

### Full Report Detail

```http
GET /reports/{report_id}
```

Use this for the generated report detail screen after completion.

Important fields:

```json
{
  "id": "uuid",
  "lat": 23.78,
  "lng": 90.27,
  "image_url": "/api/v1/reports/{id}/image",
  "normalized_image_url": "/api/v1/reports/{id}/image",
  "thumbnail_url": "/api/v1/reports/{id}/thumbnail",
  "annotation": "Standing water near school drain",
  "status": "completed",
  "validation_status": "accepted",
  "site_type": "drain",
  "water_presence": "confirmed",
  "vision_score": 0.82,
  "confidence": 0.87,
  "ward_no": "Ward No-16",
  "ward_name": "Ward No-16",
  "area_name": "Kafrul and North Kafrul",
  "display_location": "Kafrul and North Kafrul area, Ward 16",
  "risk_tier": "high",
  "visual_evidence": ["CI score 82 from Claude analysis"],
  "recommended_action": "Inspect and remove stagnant water.",
  "ai_result": {},
  "cbrs_score": 74.2,
  "spatial_score": 0.4,
  "temporal_score": 0.3,
  "cluster_score": 0.2,
  "epi_score": 0.5
}
```

### Report Actions

Create an alert for a completed high/critical report:

```http
POST /reports/{report_id}/notify-nearby
Authorization: Bearer <access_token>
```

Share a completed report to the operations feed:

```http
POST /reports/{report_id}/share-to-operations-feed
Authorization: Bearer <access_token>
```

### My Reports

```http
GET /me/reports?limit=20&offset=0
Authorization: Bearer <access_token>
```

Optional filters:

```text
status=completed
risk_tier=high
```

Receive:

```json
{
  "total": 12,
  "limit": 20,
  "offset": 0,
  "items": [
    {
      "report_id": "uuid",
      "status": "completed",
      "risk_tier": "high",
      "vision_score": 0.82,
      "ward": "Ward No-16",
      "lat": 23.78,
      "lng": 90.27,
      "image_url": "/api/v1/reports/{id}/thumbnail",
      "thumbnail_url": "/api/v1/reports/{id}/thumbnail",
      "annotation": "Standing water near school drain",
      "rejection_reason": null,
      "created_at": "...",
      "processed_at": "..."
    }
  ]
}
```

## Realtime WebSocket

Connect:

```text
wss://dengue-api.sabbirrahman.com/ws/reports
```

The backend accepts the connection and broadcasts JSON events. The client can send periodic text such as `"ping"` to keep the socket active.

The current WebSocket is global, not user-scoped. For the active report screen, only update the active progress timeline when the event `report_id` matches the submitted report.

### Report Events

Queued:

```json
{
  "type": "report_queued",
  "report_id": "uuid",
  "status": "queued",
  "user_id": "uuid"
}
```

Validating:

```json
{
  "type": "report_validating",
  "report_id": "uuid",
  "status": "validating",
  "message": "Checking image quality..."
}
```

Processing:

```json
{
  "type": "report_processing",
  "report_id": "uuid",
  "status": "processing",
  "message": "Preparing report and locating ward..."
}
```

Analyzing:

```json
{
  "type": "report_analyzing",
  "report_id": "uuid",
  "status": "analyzing",
  "message": "Analyzing breeding-site indicators..."
}
```

Completed:

```json
{
  "type": "report_completed",
  "report_id": "uuid",
  "user_id": "uuid",
  "status": "completed",
  "ward": "Ward No-16",
  "risk_tier": "high",
  "vision_score": 0.82,
  "ai_result": {}
}
```

Rejected:

```json
{
  "type": "report_rejected",
  "report_id": "uuid",
  "status": "rejected",
  "reason": "image_too_blurry",
  "details": {}
}
```

Failed:

```json
{
  "type": "report_failed",
  "report_id": "uuid",
  "status": "failed",
  "error": "..."
}
```

### Global Events

Use these to refresh map/intelligence/campaign screens:

```json
{
  "type": "breeding_signal_updated",
  "ward": "Ward No-16",
  "date": "2026-05-15",
  "breeding_site_score": 0.61,
  "report_count": 4
}
```

```json
{
  "type": "forecast_refresh_needed",
  "reason": "new_report_completed",
  "next_refresh": "scheduled"
}
```

```json
{
  "type": "forecast_refresh_completed",
  "target_date": "2026-05-15",
  "completed_at": "..."
}
```

```json
{
  "type": "intelligence_generation_completed",
  "target_date": "2026-05-15",
  "result": {}
}
```

Mobile behavior:

- Keep one shared WebSocket connection while the app is active.
- Reconnect with backoff after disconnect.
- Use polling every 2-3 seconds only for the active report if the socket is unavailable.
- On `report_completed`, call `GET /reports/{report_id}`.
- On `report_rejected`, show the reason and allow retake/reselect.
- On global forecast/intelligence events, refresh affected screens if visible.

## Ward GeoJSON

The mobile app should bundle the ward GeoJSON file that will be provided for the mobile build.

Use it for:

- Drawing ward boundaries on the map.
- Client-side ward preview while the user is reporting.
- Showing selected/tapped ward names before backend data loads.

Do not treat client-side ward matching as authoritative.

Backend remains the source of truth for saved report ward metadata. After report submission, use `GET /reports/{report_id}/status` or `GET /reports/{report_id}` to read:

```text
ward_no
ward_name
city_name
zone_no
area_name
display_location
```

Recommended mobile behavior:

- On GPS lock, run point-in-polygon locally against bundled GeoJSON.
- Display a soft label such as `Ward preview: Ward No-16`.
- Submit `client_ward_no` only for the planned no-image endpoint.
- For existing image upload, do not send ward; backend derives it from lat/lng.

## Map Tab

### Report Markers

```http
GET /map/reports?bbox=minLng,minLat,maxLng,maxLat&status=completed&limit=100
```

Optional filters:

```text
risk_tier=high
days_back=7
from_date=2026-05-01T00:00:00Z
offset=0
```

Receive:

```json
{
  "total": 42,
  "limit": 100,
  "offset": 0,
  "items": [
    {
      "id": "uuid",
      "lat": 23.78,
      "lng": 90.27,
      "ward": "Ward No-16",
      "risk_tier": "high",
      "vision_score": 0.82,
      "image_url": "/api/v1/reports/{id}/image",
      "thumbnail_url": "/api/v1/reports/{id}/thumbnail",
      "status": "completed",
      "created_at": "..."
    }
  ]
}
```

### Clusters

```http
GET /map/clusters
```

Receive GeoJSON:

```json
{
  "type": "FeatureCollection",
  "features": [
    {
      "type": "Feature",
      "geometry": {
        "type": "Point",
        "coordinates": [90.27, 23.78]
      },
      "properties": {
        "cluster_id": "uuid",
        "name": "Cluster 1",
        "risk_tier": "high",
        "mean_cbrs": 72.4,
        "report_count": 11,
        "centroid": {
          "type": "Point",
          "coordinates": [90.27, 23.78]
        },
        "created_at": "..."
      }
    }
  ]
}
```

### Forecast Ward GeoJSON

```http
GET /forecast/geojson
```

Use this for risk coloring over the bundled ward polygons. If the response includes geometry, it can also be used directly as the live forecast layer.

Important properties:

```json
{
  "properties": {
    "ward": "Ward No-16",
    "risk_tier": "high",
    "operational_priority": "watch",
    "forecast_score": 0.72,
    "ml_forecast_score": 0.68,
    "combined_hotspot_score": 0.61,
    "structural_risk_score": 0.42,
    "breeding_score": 0.55,
    "hotspot_rank": 1,
    "predicted_cases": 18,
    "confidence_score": 0.81
  }
}
```

### Forecast Summary

```http
GET /forecast/summary
```

Receive:

```json
{
  "forecast_date": "2026-05-15",
  "total_wards": 54,
  "high_risk_wards": 6,
  "critical_wards": 1,
  "avg_predicted_cases": 4.22,
  "top_hotspots": [
    {
      "ward": "Ward No-16",
      "rank": 1,
      "combined_hotspot_score": 0.61
    }
  ]
}
```

### Forecast Wards

```http
GET /forecast/wards
```

Use this for ward list panels, hotspot rankings, and search results.

### Nearby Intelligence For A Report

```http
GET /reports/{report_id}/nearby?radius=500&limit=25
```

Receive:

```json
{
  "report_id": "uuid",
  "radius_meters": 500,
  "nearby_reports_count": 4,
  "active_clusters_count": 1,
  "avg_cbrs": 62.4,
  "max_risk_tier": "high",
  "outbreak_probability": 0.42,
  "nearby_reports": [],
  "nearby_clusters": []
}
```

Map layers:

- User location from device GPS.
- Bundled ward boundaries.
- Forecast ward risk from `/forecast/geojson`.
- Recent reports from `/map/reports`.
- Clusters from `/map/clusters`.

Risk colors:

```text
critical: #ef4444
high: #fb923c
moderate: #facc15
low: #22c55e
none/info: #22d3ee
userLocation: #0ea5e9
```

## Intelligence Tab

Mobile reads stored backend intelligence. It never triggers forecast, Claude, or TTS generation.

### Latest Analysis Audio

This endpoint exists today:

```http
GET /analysis-audio/latest
```

Receive:

```json
{
  "item": {
    "id": "uuid",
    "generated_at": "...",
    "created_at": "...",
    "summary_en": "Over the last 12 hours...",
    "summary_bn": "...",
    "audio_url_en": "/audio/analysis/{id}_en.wav",
    "audio_url_bn": "/audio/analysis/{id}_bn.wav",
    "audio_status_en": "ready",
    "audio_status_bn": "skipped",
    "audio_error_en": null,
    "audio_error_bn": null,
    "risk_level": "watch",
    "top_hotspot": "Ward No-16",
    "top_hotspot_ward": "Ward No-16",
    "affected_ward_count": 3,
    "affected_wards_count": 3,
    "forecast_trend": "increasing",
    "metadata": {
      "structured_payload": {}
    }
  }
}
```

### News

```http
GET /news?limit=20
```

Receive:

```json
{
  "items": [
    {
      "id": "uuid",
      "generated_at": "2026-05-15T10:30:00Z",
      "title": "Dengue risk update for Kafrul",
      "summary": "Short display summary",
      "summary_en": "English script",
      "summary_bn": "Bangla script",
      "audio_url_en": "/audio/news/{id}_en.wav",
      "audio_url_bn": "/audio/news/{id}_bn.wav",
      "audio_status_en": "ready",
      "audio_status_bn": "skipped",
      "audio_error_en": null,
      "audio_error_bn": null,
      "ward": "Ward No-16",
      "severity": "watch",
      "operational_priority": "watch",
      "content": "Longer content",
      "tags": ["forecast", "hotspot"]
    }
  ]
}
```

### Alerts

```http
GET /alerts
```

Receive:

```json
{
  "items": [
    {
      "id": "uuid",
      "generated_at": "...",
      "ward": "Ward No-16",
      "alert_type": "hotspot",
      "severity": "high",
      "title": "Kafrul requires attention",
      "message": "Stored intelligence ranks Ward No-16 #1",
      "created_at": "..."
    }
  ]
}
```

### Generated Campaign Recommendations

```http
GET /campaigns?limit=20
```

Receive:

```json
{
  "items": [
    {
      "id": "uuid",
      "generated_at": "2026-05-15T10:30:00Z",
      "ward": "Ward No-16",
      "title": "Source reduction push for Kafrul",
      "description": "Why this campaign is needed",
      "summary_en": "English audio script",
      "summary_bn": "Bangla audio script",
      "audio_url_en": "/audio/campaigns/{id}_en.wav",
      "audio_status_en": "ready",
      "target_risk": "watch",
      "operational_priority": "watch",
      "suggested_actions": ["Inspect standing water", "Clear blocked drains"],
      "priority_score": 0.61
    }
  ]
}
```

Also available:

```http
GET /campaigns/ai-suggested?limit=20
```

Audio behavior:

- Stream audio from backend URL after resolving relative media path against `API_HOST`.
- EN is primary.
- Only show BN playback if `audio_status_bn == "ready"`.
- If audio is missing, show summary text and keep the card usable.

## Campaigns Tab

Operational campaigns are live backend objects under `/operations/campaigns`.

Generated AI campaign suggestions under `/campaigns` are recommendations. They are not the same thing as operational campaigns until converted.

### Public Campaign Discovery

```http
GET /operations/campaigns/public?sort=newest&limit=20
```

Allowed `sort` values:

```text
newest
most_active
highest_contribution
most_members
```

### List Campaigns

```http
GET /operations/campaigns?limit=20&offset=0&status=active
Authorization: Bearer <access_token>
```

`Authorization` is optional for public browsing but required for viewer-specific permissions.

### Campaign Detail

```http
GET /operations/campaigns/{campaign_id}
Authorization: Bearer <access_token>
```

Authorization is optional. Send it when logged in so the backend can return viewer state and permissions.

### Create Campaign

```http
POST /operations/campaigns
Authorization: Bearer <access_token>
Content-Type: application/json
```

Send:

```json
{
  "title": "Kafrul Drain Cleanup",
  "description": "Cleanup blocked drains and containers after rainfall.",
  "objective": "Remove visible stagnant water sources",
  "ward_no": "Ward No-16",
  "ward_name": "Ward No-16",
  "display_location": "Kafrul and North Kafrul",
  "latitude": 23.780887,
  "longitude": 90.279237,
  "status": "active",
  "visibility": "public",
  "source": "manual",
  "starts_at": "2026-06-05T09:00:00Z",
  "ends_at": "2026-06-05T13:00:00Z"
}
```

Allowed campaign statuses:

```text
draft
active
completed
cancelled
archived
```

Allowed visibility:

```text
public
private
```

### Create Campaign From AI Suggestion

```http
POST /operations/campaigns/from-ai-suggestion/{suggestion_id}
Authorization: Bearer <access_token>
```

Use this when a user taps an AI-generated recommendation and wants to start an operational campaign from it.

### Join Request

```http
POST /operations/campaigns/{campaign_id}/join-request
Authorization: Bearer <access_token>
Content-Type: application/json
```

Send:

```json
{
  "message": "I can help with cleanup and photos."
}
```

Join requests may require approval by a creator/moderator.

### Campaign Photos And Evidence

Upload campaign evidence:

```http
POST /operations/campaigns/{campaign_id}/photos
Authorization: Bearer <access_token>
Content-Type: multipart/form-data
```

Send multipart fields:

```text
image: jpeg/png/webp file
photo_type: evidence
caption: "Blocked drain before cleanup"
taken_at: "2026-06-05T09:15:00Z"
```

Allowed `photo_type` values:

```text
general
before
after
banner
evidence
```

List campaign photos:

```http
GET /operations/campaigns/{campaign_id}/photos?limit=30&cursor=<next_cursor>
Authorization: Bearer <access_token>
```

Get optimized photo:

```http
GET /operations/campaigns/{campaign_id}/photos/{photo_id}/optimized
```

Get photo thumbnail:

```http
GET /operations/campaigns/{campaign_id}/photos/{photo_id}/thumbnail
```

### Campaign Tasks

List tasks:

```http
GET /operations/campaigns/{campaign_id}/tasks
Authorization: Bearer <access_token>
```

Create task:

```http
POST /operations/campaigns/{campaign_id}/tasks
Authorization: Bearer <access_token>
Content-Type: application/json
```

Complete task:

```http
POST /operations/campaigns/{campaign_id}/tasks/{task_id}/complete
Authorization: Bearer <access_token>
```

### My Campaigns

```http
GET /me/campaigns
Authorization: Bearer <access_token>
```

Returns created, joined, pending, rejected, and managed campaign sections.

## Me Tab

### Profile

Use:

```http
GET /auth/me
Authorization: Bearer <access_token>
```

### Avatar Upload

```http
POST /me/avatar
Authorization: Bearer <access_token>
Content-Type: multipart/form-data
```

Send:

```text
image: jpeg/png/webp file
```

Receive:

```json
{
  "avatar_url": "/api/v1/me/avatar/{user_id}/optimized",
  "avatar_thumbnail_url": "/api/v1/me/avatar/{user_id}/thumb",
  "user": {}
}
```

### Activity

```http
GET /me/activity
Authorization: Bearer <access_token>
```

Receive:

```json
{
  "items": [
    {
      "type": "completed_analysis",
      "report_id": "uuid",
      "status": "completed",
      "risk_tier": "high",
      "ward": "Ward No-16",
      "created_at": "...",
      "processed_at": "...",
      "message": "Analysis completed"
    }
  ]
}
```

### Contributions

```http
GET /me/contributions
Authorization: Bearer <access_token>
```

Receive:

```json
{
  "total_reports": 12,
  "completed_reports": 10,
  "rejected_reports": 2,
  "high_risk_reports": 3,
  "critical_reports": 1,
  "wards_contributed": 5,
  "campaign_count": 2,
  "approved_campaign_photos": 4,
  "completed_tasks": 1,
  "pending_join_requests": 1,
  "last_submission_at": "...",
  "contribution_score": 143
}
```

## Screen Notes

### Report Screen

Required controls:

- Location permission state.
- GPS accuracy.
- Camera capture.
- Gallery picker.
- Short note input.
- Submit button disabled until GPS is available and either image mode is ready or no-image mode is supported by backend.

After submit:

- Show progress timeline immediately.
- Keep the report ID visible in debug/dev builds.
- Fetch final detail after completion.
- Let user open final report on map.

### Map Screen

Required controls:

- My location.
- Recenter.
- Risk filter.
- Days-back filter.
- Layer toggles for reports, clusters, forecast wards, and ward boundaries.

### Intelligence Screen

Required controls:

- Audio player.
- Latest analysis card.
- News cards.
- AI campaign recommendation cards.

### Campaigns Screen

Required controls:

- Public campaign list.
- Joined/my campaign section.
- Create campaign form.
- Join request action.
- Evidence photo upload for campaign members.

### Me Screen

Required controls:

- Profile card.
- Contribution score.
- My reports.
- Activity feed.
- My campaigns.

## Design Direction

Use the dark operational style from the web mockup, but keep the mobile app dense and usable.

Core colors:

```text
bgMain: #05090d
bgShell: #141414
bgPanel: #141414
bgPanelSoft: #1e1e1e
bgCard: #141414
borderSoft: rgba(255, 255, 255, 0.08)
borderPanel: rgba(255, 255, 255, 0.12)
textMain: #f4f7fb
textMuted: #9aa7b5
textSoft: #6f7d8c
accent: #34b27b
accentSoft: rgba(52, 178, 123, 0.12)
accentBorder: rgba(52, 178, 123, 0.28)
```

Status colors:

```text
critical: #ef4444
high: #fb923c
moderate: #facc15
low: #22c55e
info: #22d3ee
success: #22c55e
```

UI rules:

- Card radius: `8px`.
- Primary button height: `44-48px`.
- Use icons for map layers, camera, gallery, audio, refresh, location, and profile actions.
- Avoid marketing-style hero pages inside the app.
- Keep report submission as the first-class experience.
- Do not hide GPS status; it is mandatory for reporting.

## Existing Versus Planned Backend

Existing live endpoints documented above:

- `/auth/register`
- `/auth/login`
- `/auth/google`
- `/auth/refresh`
- `/auth/me`
- `/reports/upload`
- `/reports/{report_id}/status`
- `/reports/{report_id}`
- `/reports/{report_id}/notify-nearby`
- `/reports/{report_id}/share-to-operations-feed`
- `/reports/{report_id}/nearby`
- `/map/reports`
- `/map/clusters`
- `/forecast/wards`
- `/forecast/geojson`
- `/forecast/summary`
- `/analysis-audio/latest`
- `/news`
- `/alerts`
- `/campaigns`
- `/campaigns/ai-suggested`
- `/operations/campaigns`
- `/operations/campaigns/public`
- `/operations/campaigns/from-ai-suggestion/{suggestion_id}`
- `/operations/campaigns/{campaign_id}/join-request`
- `/operations/campaigns/{campaign_id}/photos`
- `/operations/campaigns/{campaign_id}/tasks`
- `/me/avatar`
- `/me/reports`
- `/me/activity`
- `/me/contributions`
- `/me/campaigns`

Planned backend work:

- `POST /reports` for no-image location/text reports.
- The planned endpoint must use the same idempotency and WebSocket lifecycle pattern as `POST /reports/upload`.

## Mobile Acceptance Checklist

- Production API base is `https://dengue-api.sabbirrahman.com/api/v1`.
- Production WebSocket is `wss://dengue-api.sabbirrahman.com/ws/reports`.
- All relative media URLs are resolved against `https://dengue-api.sabbirrahman.com`.
- Report flow requires GPS before submit.
- Camera capture and gallery upload both call `POST /reports/upload`.
- No-image reports are gated until `POST /reports` exists.
- Every submit attempt uses a unique `Idempotency-Key`.
- Active report progress is driven by WebSocket events matching the active `report_id`.
- Polling is fallback only.
- Final generated report detail is loaded with `GET /reports/{report_id}`.
- Bundled ward GeoJSON is used for map display and preview only.
- Backend ward lookup is treated as authoritative.
- Android Google OAuth sends Google `id_token` to `POST /auth/google`.
