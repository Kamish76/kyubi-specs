# 07 — Database

**Purpose:** Identity strategy, Supabase PostgreSQL conventions, and migration/snapshot versioning rules.

**Confidence note:** verified against `CSci 135 - 02 LT2 Software Planning and Analysis.pdf` (Procedure 6) and `kyubi-api/AGENTS.md` on 2026-11-17. `db-schema/v1.0.0.sql` is not yet generated. The code wins (see 16).

## Identity Strategy

- **Foreign keys:** Both local (client) and server (Supabase PostgreSQL) databases **must** use `*_uuid` as foreign keys. *Miss →* local-to-server sync breaks when client records are created offline or before server indexing.
- **Server `id`:** Used strictly for server-side indexing only; never expose or use `id` as a cross-system foreign key.

## Schema & Migration Versioning (`kyubi-specs/db-schema/`)

- **Idempotent MVP baseline:** `kyubi-specs/db-schema/v1.0.0.sql`
- **Forward migrations** (developer/agent adds or alters tables): bump patch (`v1.0.0 -> v1.0.1 -> v1.0.2`).
- **Full SQL snapshots** (exported from Supabase to local): bump minor (`v1.0.0 -> v1.1.0 -> v1.2.0`).
