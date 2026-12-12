# 13 — Dependencies

**Purpose:** Dependency selection policy, approved stack choices, and deliberate rejections.

**Confidence note:** verified against `kyubi-*/AGENTS.md` and `kyubi-specs/analysis/business-logic-v1.0.md` on 2026-11-17. No package manifests (`package.json`, `build.gradle`, etc.) exist yet. The code wins (see 16).

## Planned Platform Dependencies

- **Web (`kyubi-web`):** Next.js (App Router, React, Pure CSS).
- **Mobile (`kyubi-android`):** Expo / React Native (`expo-location`, `expo-sqlite`, native widget bridge).
- **API & Database (`kyubi-api`):** Node.js + **Neon Serverless PostgreSQL** (via standard `DATABASE_URL` / `@neondatabase/serverless` or `pg`), keeping DDL vendor-neutral for drop-in portability to Supabase PostgreSQL if required.
- **Auth:** Google Sign-In integration.
- **Policy:** Do not add dependencies for trivial utilities; record every new framework or SDK here with its reason and upgrade traps.
