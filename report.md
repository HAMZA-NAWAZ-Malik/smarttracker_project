# Project Report — SmartTracker

## Introduction & Objectives
SmartTracker is a cross-platform Flutter app that integrates device GPS and Camera, syncs activity logs to a REST API, and stores recent activities offline.

## API Design + Endpoints
Base URL: `http://YOUR_API_BASE_URL/api`

Endpoints:
- GET `/activities` — get all activities
- POST `/activities` — create activity (body: latitude, longitude, timestamp, image_url)
- DELETE `/activities/:id` — delete activity

## App Architecture
Layers:
- models: data objects
- services: API, GPS, Camera, Storage
- repositories: data access abstraction
- providers: state management (Provider)
- ui/screens/widgets: presentation

Data flow: UI → Provider → Repository → Services

## Sensor Handling
- GPS using geolocator plugin
- Camera using camera plugin
- Permissions handled via plugin permission flows (request at runtime)

## Offline Storage Mechanism
- SharedPreferences stores last 5 activities as JSON string under key `recentActivities`.

## Testing Scenarios
- API tests: use Postman (collection included)
- Sensor tests: location permission denied/allowed, camera capture
- Offline tests: airplane mode — app should show cached 5 activities