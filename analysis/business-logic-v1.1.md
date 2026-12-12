# Business Logic (v1.1)

> Development of an Android-based Offline-First Proximity Alert and Micro-Discovery Widget Game using Expo, Next.js, Node.js, and Neon PostgreSQL for Local Commuters and Communities

- Allowed Platforms: Android

## Project Details

- Company/Startup/Team Name: `studio402`
- Project Code Name: `Kyubi`
- Project Short Code: `QB`
- Short Description: An offline-first mobile proximity alert and micro-discovery widget game where communities pin and verify expiring local updates without user tracking.
- Long Description: Kyubi (`QB`) is a lightweight, offline-first mobile application (Android & iOS via Expo, paired with a Node.js API, a unified Neon PostgreSQL backend, and a Next.js web compliance/moderation portal) that replaces noisy group-chat scrolling with a glanceable home-screen widget and offline proximity alerts. Users drop time-limited, zone-snapped pings across practical categories (road/commute checkpoints and floods, pop-up food/service availability, and local utility outages). Whenever a device has internet, active nearby pings are cached in local SQLite (`*_uuid` keys). In the background, OS-native cell/Wi-Fi geofencing (`GeofencingClient` / `CLLocationManager`, ~1–2% battery/day) evaluates proximity strictly on-device—never uploading per-user movement trails—and fires offline-capable local notifications and widget updates with 1-tap `Legit` or `Gone` verification. Independent confirmations award personal, non-convertible XP to the original pinger, unlocking personal Scout ranks and widget cosmetics.

## User Levels

| User Level              | Description |
| ----------------------- | ----------- |
| A. System Administrator | Maintains/overrides system/server configurations, retention jobs, and performs regular backups. |
| B. Administrator        | Manages general system settings, category configurations, and periodic system analytics and reports via the web console. |
| C. Moderator            | Reviews flagged pings and issues private community-guideline hits via the web moderation console. |
| D. Contributor          | Authenticated mobile user who creates expiring pings, verifies nearby pings via widget/notification, and earns personal XP. |
| E. Guest                | Users who do not log in, viewing only aggregated/verified public zone pulses on the web or read-only preview. |

## System Requirements

1. The app shall allow users to authenticate using Google Sign-In integration.
2. The app shall allow Contributors to drop location-pinned, time-limited pings across core categories (`Road / Commute` TTL `2h`, `Food / Pop-ups` TTL `4h`, `Local Utility` TTL `4h`) snapped to public/coarse road or zone anchors.
3. Before creating a new ping, the app and `kyubi-api` shall check for an active ping of the same category within `150 m` and prompt the user to confirm (`Legit`) the existing ping instead of creating a duplicate.
4. The app shall sync active, non-expired pings to an on-device SQLite cache (`*_uuid` keys) whenever internet connectivity is available.
5. The app shall evaluate proximity strictly on-device using OS-native geofencing (`radius ≥ 100 m`, dynamic nearest-20 region swapping) without continuous GPS polling or uploading user trails, and shall include a non-blocking Android battery-optimization onboarding check.
6. The app shall trigger local proximity notifications and update a home-screen widget with 1-tap `Legit` / `Gone` verification actions queued offline as `(action_uuid, ping_uuid, vote_type, queued_at)` and reconciled by `kyubi-api` only when `queued_at <= ping.expires_at`.
7. The app shall enforce one vote per `(ping_uuid, user_uuid)` (blocking self-votes), mark a ping `Verified` at `≥ 3` unique `Legit` confirms, expire a ping early at `≥ 3` unique `Gone` votes (or when `Gone - Legit >= 3` after 15 minutes), and award personal, non-convertible, capped XP (`+10 XP` on `Verified`, `+5 XP` per additional confirm up to `+50 XP` max per ping; `0 XP` if hidden by a guideline hit).
8. The app shall allow Moderators and Administrators to review flagged pings, manage category TTLs, and issue private community-guideline hits (e.g., `3` active hits trigger a temporary posting cooldown) via the `kyubi-web` console.

## Required Solution Layers

1. Security and privacy by design: Data Privacy Act compliance, road/zone-snapped location protection, category-based retention limits (`2h`–`4h`), zero per-user GPS movement trails stored on the server, aggregation thresholds (`≥ 3` independent confirmations for `Verified`), explicit opt-in consent toggle (default `false`) for any anonymized/aggregated data export/resale, and private community-guideline hits instead of visible reputation scores.

## MVP Features and Access

| Feature                                                    | Access        |
| ---------------------------------------------------------- | ------------- |
| 1. View aggregated/verified public zone pulse feed         | A,B,C,D,E     |
| 2. Google Sign-In, privacy consent & offline SQLite sync   | A,B,C,D       |
| 3. Create expiring location-snapped ping (150 m dedup)     | A,B,C,D       |
| 4. On-device geofence alert & 1-tap widget/notif verify    | A,B,C,D       |
| 5. Personal XP progression & cosmetic widget unlocks       | A,B,C,D       |
| 6. Flag review & private community-guideline hits          | A,B,C         |
| 7. Category TTL config, retention pruning & system backups | A,B           |
| 8. Server/DB overrides & infrastructure configuration      | A             |

## Notes
- Mobile client (`kyubi-android`) targets Android & iOS via Expo Development Builds (`expo-location` geofencing + `expo-sqlite` + home-screen widget); `W` is set to `Android` per course title rules.
- `kyubi-api` (Node.js) mediates all client-to-PostgreSQL communication against a unified **Neon PostgreSQL** database shared with `kyubi-web` (Next.js) to enforce privacy, deduplication, aggregation thresholds, and rate limits server-side.
- **Neon <-> Supabase Portability:** All schemas (`kyubi-specs/design/db-schema/v*.sql`) use pure, vendor-neutral PostgreSQL DDL and standard `DATABASE_URL` connections in `kyubi-api` (no Neon-only SQL extensions or client-side Supabase SDK lock-in), keeping migration between Neon and Supabase seamless if needed.
- `kyubi-web` (Next.js) serves the regulatory compliance, consent/privacy policy, public aggregated pulse view, and Moderator/Admin console.
