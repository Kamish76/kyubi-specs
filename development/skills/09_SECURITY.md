# 09 — Security & Privacy

**Purpose:** Threat model, authentication, privacy-by-design layers, and secret-handling rules for `Kyubi`.

**Confidence note:** verified against `kyubi-specs/analysis/business-logic-v1.0.md` and `CSci 135 - 02 LT2 Software Planning and Analysis.pdf` on 2026-11-17. The code wins (see 16).

## Required Solution Layers

1. **Authentication:** Google Sign-In integration (from `analysis/business-logic-v1.0.md`).
2. **Privacy by Design & Data Privacy Act Compliance:**
   - Location protection (no raw/exact user coordinates exposed unnecessarily).
   - Retention limits on user-contributed content.
   - No per-user activity trails.
   - Aggregation thresholds before surfacing location/trend data.
   - Explicit user consent required for any data resale (last resort only).
   - Community-guideline enforcement via hits instead of visible reputation scores.

## Secrets Handling

- Never commit `.env`, API keys, service-role keys, or SSH keys. Name env vars in docs, never their values. *Miss →* public GitHub repos expose credentials immediately.
