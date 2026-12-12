# 08 — API

**Purpose:** Backend API contract, route inventory, auth rules, and response envelope for `kyubi-api`.

**Confidence note:** verified against `kyubi-api/AGENTS.md` on 2026-11-17. No endpoints or framework code exist yet (greenfield). The code wins (see 16).

## Status

No routes exist yet. Populate this document as soon as `kyubi-api` is scaffolded:
- Document the standard JSON response envelope.
- List every route with its auth level (aligned with `kyubi-specs/analysis/business-logic-v1.x.md` User Levels A–E).
- Enforce `*_uuid` in all request/response payloads (`07_DATABASE.md`).
