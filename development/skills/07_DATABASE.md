# 07 — Database

**Purpose:** Identity strategy, unified Neon PostgreSQL conventions (with Supabase portability), and migration/snapshot versioning rules.

**Confidence note:** verified against `kyubi-specs/design/db-schema/v1.0.0.sql`, `kyubi-specs/design/db-design-choices.md`, and `kyubi-specs/analysis/business-logic-v1.1.md` on 2026-11-17. The code wins (see 16).

## Engine & Neon <-> Supabase Portability

- **Primary Database:** Unified **Neon Serverless PostgreSQL** shared by `kyubi-android` (Expo) and `kyubi-web` (Next.js) via `kyubi-api` (Node.js).
- **Migration Readiness (Neon <-> Supabase):**
  1. Keep `kyubi-specs/design/db-schema/v*.sql` strictly **pure, vendor-neutral PostgreSQL DDL** (no Neon-only extensions or Supabase `auth.*` schema foreign keys). *Miss →* `pg_dump`/DDL replay fails when switching providers.
  2. Connect exclusively via standard `DATABASE_URL` in `kyubi-api`; never couple `kyubi-android` or `kyubi-web` directly to provider-specific client SDKs. *Miss →* switching between Neon and Supabase requires rewriting client data layers.

## Identity Strategy

- **Foreign keys:** Both local (client) and server (Supabase PostgreSQL) databases **must** use `*_uuid` as foreign keys. *Miss →* local-to-server sync breaks when client records are created offline or before server indexing.
- **Server `id`:** Used strictly for server-side indexing only; never expose or use `id` as a cross-system foreign key.

## Schema & Migration Versioning (`kyubi-specs/design/db-schema/`)

- **Idempotent MVP baseline:** `kyubi-specs/design/db-schema/v1.0.0.sql`
- **Forward migrations** (developer/agent adds or alters tables): bump patch (`v1.0.0 -> v1.0.1 -> v1.0.2`).
- **Full SQL snapshots** (exported from Supabase to local): bump minor (`v1.0.0 -> v1.1.0 -> v1.2.0`).
