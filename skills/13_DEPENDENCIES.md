# 13 — Dependencies

**Purpose:** Dependency selection policy, approved stack choices, and deliberate rejections.

**Confidence note:** verified against `kyubi-*/AGENTS.md` and `kyubi-specs/business-logic-v1.0.md` on 2026-11-17. No package manifests (`package.json`, `build.gradle`, etc.) exist yet. The code wins (see 16).

## Planned Platform Dependencies

- **Database:** Supabase PostgreSQL (mediated by `kyubi-api`).
- **Auth:** Google Sign-In integration.
- **Policy:** Do not add dependencies for trivial utilities; record every new framework or SDK here with its reason and upgrade traps.
