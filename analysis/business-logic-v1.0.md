# Business Logic

> Development of an Android-based Offline-First Proximity Alert and Micro-Discovery Widget Game using Expo, Node.js, and Supabase for Local Commuters and Communities

- Allowed Platforms: Android

## Project Details

- Company/Startup/Team Name: `studio402`
- Project Code Name: `Kyubi`
- Project Short Code: `QB`
- Short Description: An offline-first mobile proximity alert and micro-discovery widget game where communities pin and verify expiring local updates without user tracking.
- Long Description: Kyubi (`QB`) is a lightweight, offline-first mobile application (Android & iOS via Expo, paired with a Node.js API, Supabase PostgreSQL backend, and a web compliance/moderation portal) that turns everyday local awareness into a low-friction widget game. Users drop time-limited, zone-snapped pings across practical categories (road/commute checkpoints and floods, pop-up food/service availability, and local utility outages). Whenever a device has internet, active nearby pings are cached in local SQLite (`*_uuid` keys). In the background, OS-native geofencing (`GeofencingClient` / `CLLocationManager`) evaluates proximity strictly on-device—never uploading per-user movement trails—and fires offline-capable local notifications and home-screen widget updates with 1-tap `Legit` or `Gone` verification. Independent confirmations award personal, non-convertible XP to the original pinger, unlocking personal Scout ranks and widget cosmetics.

## User Levels

| User Level              | Description |
| ----------------------- | ----------- |
| A. System Administrator | Maintains/overrides system/server configurations, retention jobs, and performs regular backups. |
| B. Administrator        | Manages general system settings, category configurations, and periodic system analytics and reports via the web console. |
| C. Moderator            | Reviews flagged pings and issues community-guideline hits via the web moderation console. |
| D. Contributor          | Authenticated mobile user who creates expiring pings, verifies nearby pings via widget/notification, and earns personal XP. |
| E. Guest                | Users who do not log in, viewing only aggregated/verified public zone pulses on the web or read-only preview. |

## System Requirements

1. The app shall allow users to authenticate using Google Sign-In integration.
2. The app shall allow Contributors to drop location-pinned, time-limited pings across core categories (Road/Commute, Food/Pop-ups, Local Utility) snapped to public/coarse anchors.
3. The app shall sync active, non-expired pings to an on-device SQLite cache (`*_uuid` keys) whenever internet connectivity is available.
4. The app shall evaluate proximity strictly on-device using OS-native geofencing (`≥ 100 m` radius, dynamic nearest-20 region swapping) so it works offline without continuous GPS polling or uploading user trails.
5. The app shall trigger local proximity notifications and update a lightweight home-screen widget with 1-tap `Legit` / `Gone` verification actions that queue offline and sync later.
6. The app shall award personal, non-convertible XP to the original pinger as independent users confirm a ping, unlocking cosmetic widget themes and personal Scout tiers (with no public reputation score or monetary/credit rewards).
7. The app shall allow Moderators and Administrators to review flagged pings, manage category TTLs, and issue private community-guideline hits via the `kyubi-web` console.

## Required Solution Layers

1. Security and privacy by design: Data Privacy Act compliance, coarse/zone-snapped location protection, automatic ping retention limits/expiry, zero per-user GPS movement trails stored on the server, aggregation thresholds (e.g., ≥ 3 independent confirmations to mark a ping `Verified`), explicit consent for any aggregated data resale/export, and private community-guideline hits instead of visible reputation scores.

## MVP Features and Access

| Feature                                                    | Access        |
| ---------------------------------------------------------- | ------------- |
| 1. View aggregated/verified public zone pulse feed         | A,B,C,D,E     |
| 2. Google Sign-In & offline SQLite ping cache sync         | A,B,C,D       |
| 3. Create expiring location-snapped ping                   | A,B,C,D       |
| 4. On-device geofence alert & 1-tap widget/notif verify    | A,B,C,D       |
| 5. Personal XP progression & cosmetic widget unlocks       | A,B,C,D       |
| 6. Flag review & private community-guideline hits          | A,B,C         |
| 7. Category TTL config, retention pruning & system backups | A,B           |
| 8. Server/DB overrides & infrastructure configuration      | A             |

## Notes
- Mobile client (`kyubi-android`) targets Android & iOS via Expo Development Builds (`expo-location` geofencing + `expo-sqlite` + home-screen widget); `W` is set to `Android` per course title rules.
- `kyubi-api` mediates all client-to-Supabase communication to enforce privacy, aggregation thresholds, and rate limits server-side.
- `kyubi-web` serves the regulatory compliance, public aggregated pulse view, and Moderator/Admin console.
