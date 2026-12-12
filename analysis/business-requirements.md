# Business Requirements

TITLE: Development of an Android-based Offline-First Proximity Alert and Micro-Discovery Widget Game using Expo, Next.js, Node.js, and Neon PostgreSQL for Local Commuters and Communities
TEAM: studio402

## Requirements

```
# Requirements Determination

## User Requirements
1. The users can sign up, sign in, and sign out securely using Google Sign-In.
1.1. Users will be able to manage explicit opt-in privacy consent for anonymized aggregated data sharing at any time.
2. Administrators will be able to manage user accounts and assign system roles.
3. The users can view verified public zone pulse feeds and sync active nearby pings to local storage for offline access.
4. The users can create expiring location-snapped pings across core local categories without exposing exact personal coordinates.
4.1. The app will detect active nearby same-category pings and prompt users to confirm them instead of creating duplicates.
5. The app will evaluate proximity on-device via geofencing and deliver local alerts and home-screen widget updates with offline 1-tap verification.
5.1. The app will aggregate independent user votes to mark pings as verified or expire them early while blocking duplicate and self-votes.
6. The users can earn personal non-convertible XP from verified pings to unlock Scout ranks and cosmetic widget themes, or purchase optional cosmetic packs.
7. The users can subscribe to an optional Kyubi Plus plan to unlock expanded offline alert zones and extended verified ping history.
8. Moderators and administrators will be able to review flagged pings, issue private community-guideline hits with posting cooldowns, and configure category expiry rules.
9. Administrators will be able to provision anonymized aggregated zone pulse API access for authorized partner organizations using only opted-in data.
---
-1. The app will preserve low daily battery usage through OS-native geofencing without continuous GPS polling and include a non-blocking Android battery-optimization check.
-2. The system will store zero per-user GPS movement trails on the server and automatically prune expired ping records under Data Privacy Act retention limits.
-3. The system will keep database schemas vendor-neutral PostgreSQL DDL to support seamless portability between Neon PostgreSQL and Supabase.
-4. The app will avoid deceptive consent patterns and maintain accessible, clear privacy notices across mobile and web interfaces.
-5. System administrators will be able to perform infrastructure overrides and scheduled database backups.
-6. The mobile application will support iOS devices in a future release alongside Android.
-7. The system will provide Filipino and regional language localization and built-in help guides.

## Functional Requirements
1. Google Sign-In Authentication: The system shall allow the users to sign up, sign in, and sign out securely using their Google accounts.
1.1. Privacy Consent Toggle: The system shall allow the users to review privacy notices and toggle explicit opt-in consent for anonymized aggregated data export with a default off state.
2. User Account and Role Management: The system shall allow the administrators to view, edit, deactivate, and assign System Administrator, Administrator, Moderator, and Contributor roles to accounts.
3. Public Zone Pulse Feed: The system shall allow the users to browse aggregated and verified local zone updates on mobile or web without requiring an account.
3. Offline SQLite Ping Cache: The system shall allow the users to automatically synchronize active non-expired nearby pings into an on-device SQLite cache whenever internet connectivity is available.
4. Location-Snapped Ping Creation: The system shall allow the users to drop time-limited pings across Road or Commute, Food or Pop-ups, and Local Utility categories snapped to coarse public road or zone anchors.
4.1. Proximity Duplicate Check: The system shall allow the users to see matching active same-category pings within 150 meters before posting and confirm an existing ping instead of creating a duplicate.
5. On-Device Geofence Alerts and Widget: The system shall allow the users to receive offline-capable local proximity notifications and home-screen widget updates triggered by on-device geofencing.
5. Offline Verification Queue: The system shall allow the users to tap Legit or Gone from a notification or widget while offline, queue the action locally, and reconcile it on reconnect if queued before ping expiry.
5.1. Crowd Verification and Early Expiry: The system shall allow the users to cast one vote per ping excluding their own, automatically marking pings Verified at 3 unique Legit votes or expiring them early at 3 unique Gone votes.
6. Personal XP and Scout Progression: The system shall allow the users to earn capped personal non-convertible XP when their pings reach Verified status and unlock cosmetic widget themes and Scout tiers.
6. Cosmetic Widget Pack Purchases: The system shall allow the users to purchase optional cosmetic widget themes and Scout icon packs through supported payment channels.
7. Kyubi Plus Subscription: The system shall allow the users to subscribe to, renew, or cancel an optional Kyubi Plus plan via GCash, Maya, or Google Play to unlock expanded offline alert zones and extended verified ping history.
8. Ping Flagging and Moderation Review: The system shall allow the users to flag inaccurate or abusive pings and allow the moderators to review flags, hide violating pings, and issue private community-guideline hits with temporary posting cooldowns.
8. Category TTL Configuration: The system shall allow the administrators to configure category expiry durations and enforce automatic retention pruning via the web console.
9. Opt-In Zone Pulse API Access: The system shall allow the administrators to manage partner API keys and serve anonymized threshold-aggregated zone pulse feeds derived strictly from opted-in contributions.
```
