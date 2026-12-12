# 01 — Architecture

**Purpose:** High-level system model, repository ownership boundaries, and Architecture Decision Records (ADRs) for `Kyubi` (`QB`).

**Confidence note:** verified against `AGENTS.md`, `kyubi-*/AGENTS.md`, and `kyubi-specs/development/git-guidelines.md` on 2026-11-17. Application code does not exist yet (greenfield). The code wins (see 16).

## System Model

`Kyubi` (`QB`, by `studio402`) is a four-repository ecosystem sharing one product identity. Specifications and database schemas live in `kyubi-specs`; a dedicated backend (`kyubi-api`) mediates all communication between the Supabase PostgreSQL database and the two client applications (`kyubi-web` and `kyubi-android`).

## Component Ownership

| Repository | Prefix | Owns | Must NOT Own |
|---|---|---|---|
| `kyubi-specs` | `SQB` | Business logic, environmental scanning, DB schema (`design/db-schema/`), git/versioning guidelines, skills docs | Runtime application code or secrets |
| `kyubi-api` | `BQB` | Backend API mediating between Supabase PostgreSQL and web/Android clients | Direct UI rendering |
| `kyubi-web` | `WQB` | Front-end web application and regulatory compliance UI | Direct DB credentials or bypassing `kyubi-api` |
| `kyubi-android` | `AQB` | Native/mobile Android application | Direct DB credentials or bypassing `kyubi-api` |

## Decision Records

### Decision: Four-repository ecosystem split (2026-11-17, studio402)
**Status:** accepted
**Context / Choice / Alternatives / Consequences:** Course LT2 spec requires separate public GitHub repos per layer (`kyubi-specs`, `kyubi-web`, `kyubi-api`, `kyubi-android`); chosen over a monorepo so each deployable has independent release tags (`SQB`, `WQB`, `BQB`, `AQB`), at the cost of requiring atomic cross-repo commits and lockstep tracking (`04_CHANGE_RULES.md`).

### Decision: Client-to-Supabase mediation via `kyubi-api` (2026-11-17, studio402)
**Status:** accepted
**Context / Choice / Alternatives / Consequences:** `kyubi-api/AGENTS.md` defines the API as the mediator between Supabase and clients; chosen over direct client-to-Supabase calls so privacy/retention/aggregation rules (`09_SECURITY.md`) are enforced server-side.
