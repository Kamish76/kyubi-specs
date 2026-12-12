# Business Logic — v1.1 Proposed Revisions

> Proposed MVP gap-closure and positioning refinements for [business-logic-v1.0.md](business-logic-v1.0.md). Review and select which revisions to integrate into `business-logic-v1.1.md`.

## Summary of Identified MVP Gaps

1. **Duplicate / Spam Ping Flood Prevention:** Without a spatial-temporal deduplication rule, 10 users at the same checkpoint or takoyaki stall will drop 10 overlapping pings, splitting `Legit` votes and spamming geofence alerts.
2. **Offline Sync Conflict & Stale-Vote Handling:** Users offline for hours may tap `Legit` or `Gone` on a ping that already expired on the server before they regain signal. Needs deterministic server-side reconciliation rules.
3. **One-Vote-Per-User-Per-Ping & Self-Vote Guard:** Nothing in v1.0 prevents a user from tapping `Legit` on their own ping or voting repeatedly offline to farm XP.
4. **XP & Guideline-Hit Balancing (Anti-Abuse):** Needs an explicit XP cap per ping and clear thresholds for when `Gone` votes auto-expire a ping vs. when a Moderator issues a community-guideline hit.
5. **Android/iOS OS Geofence Operational Guardrails:** Needs explicit MVP handling for the iOS 20-region / Android 100-region OS cap, Android battery-optimization exemption prompt, and minimum 100 m geofence radius.
6. **Data Privacy Act & Consent Surface:** `kyubi-web` and onboarding need an explicit privacy notice + opt-in consent toggle for any anonymized/aggregated data export, plus clear retention-limit numbers (TTL per category).

---

## Proposed Additions & Clarifications (Lean MVP — No Over-Engineering)

### 1. Category TTLs & Spatial Deduplication Rules
- **Default Retention Limits (TTL):**
  - `Road / Commute` (checkpoints, traffic, PUVs, floods): **2 hours**
  - `Food / Pop-ups` (stalls, canteen availability): **4 hours**
  - `Local Utility` (brownouts, Wi-Fi/signal, facility status): **4 hours**
- **Proximity Deduplication:** Before creating a new ping, `kyubi-api` (and local SQLite) checks for an active ping of the same category within **150 m**; if one exists, the client prompts the user to **confirm (`Legit`)** the existing ping instead of creating a duplicate.

### 2. Aggregation, Auto-Expiry & Anti-Abuse Rules
- **Verification Threshold:** A ping starts as `Unverified` and transitions to `Verified` once it receives **≥ 3 unique `Legit` confirmations** (excluding the creator).
- **Early Expiry:** A ping transitions to `Expired` early if it receives **≥ 3 unique `Gone` votes** (or `Gone` votes exceed `Legit` votes by 3 after the first 15 minutes).
- **Vote & XP Guardrails:**
  - Creators cannot vote on their own ping.
  - Each Contributor gets **1 vote (`Legit` or `Gone`) per `ping_uuid`**, enforced server-side via unique `(ping_uuid, user_uuid)`.
  - Personal XP per ping is capped (e.g., `+10 XP` base on `Verified`, `+5 XP` per additional confirm up to **+50 XP max per ping**) and **0 XP** if the ping is hidden by a guideline hit.
  - **No public XP/reputation display:** XP, Scout rank, and widget cosmetics are visible only to the owning user.

### 3. Offline Sync & OS Geofencing Contract
- **Nearest-20 Region Swapping:** `kyubi-android` stores all active synced pings in SQLite and registers only the **closest 18–20** active geofences (`radius ≥ 100 m`) with `expo-location`, swapping on Significant Location Change or manual/periodic sync.
- **Offline Vote Queue:** Queued `Legit` / `Gone` actions store `(action_uuid, ping_uuid, vote_type, queued_at)`. On reconnect, `kyubi-api` accepts votes where `queued_at <= ping.expires_at` (ignoring votes queued after expiry without erroring the batch).
- **Battery Optimization Onboarding:** On Android, onboarding includes a non-blocking check prompting users to allow background location + disable aggressive battery optimization for reliable alerts.

### 4. Privacy, Consent & Moderation Layer
- **Zero Per-User Trails:** Background geofence checks run 100% locally; `kyubi-api` only receives coordinates when a user explicitly drops a new ping, and snaps/rounds coordinates to public road/zone anchors before storage.
- **Consent & Data Resale:** Explicit opt-in toggle during onboarding (default `false`) for any future anonymized/aggregated analytics export; raw user data is never sold.
- **Community-Guideline Hits:** Moderators review reported pings in `kyubi-web` and can hide a ping and issue a private guideline hit (`strike`). Thresholds (e.g., 3 active hits = temporary posting cooldown) are visible only to the affected user and Moderators.

---

## Strengthened Positioning (For `Long Description` / Pitch)
- **Why Kyubi Beats Messenger GCs:** Replaces noisy group-chat scrolling (*"baha pa ba?" / "open pa ba?"*) with a glanceable home-screen widget and offline proximity alerts.
- **Why Kyubi Stays Lightweight:** OS-delegated cell/Wi-Fi geofencing (~1–2% battery/day) instead of continuous GPS polling.
- **Why Kyubi Is Privacy-Safe:** On-device matching means the server never knows where a user travels.

---

*Next step: Tell me which revisions above (1–4) you want to keep, modify, or drop, and I will finalize `kyubi-specs/analysis/business-logic-v1.1.md` and atomically push across repos.*
