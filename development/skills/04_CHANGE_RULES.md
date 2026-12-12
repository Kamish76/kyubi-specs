# 04 — Change Rules (Lockstep Sets)

**Purpose:** Track values, schemas, and conventions mirrored across repositories that break silently if updated in only one place.

**Confidence note:** verified against `kyubi-specs/development/git-guidelines.md` and `AGENTS.md` on 2026-11-17. Runtime lockstep sets (DTOs, enums) will be added as code is written. The code wins (see 16).

## Lockstep Set 1 — Ecosystem Identity & Product Prefixes

1. `kyubi-specs/development/git-guidelines.md` (`Kyubi`, `QB`, `SQB`, `WQB`, `BQB`, `AQB`)
2. GitHub repository names (`kyubi-specs`, `kyubi-web`, `kyubi-api`, `kyubi-android`)
3. Per-repo `AGENTS.md` files (`kyubi-*/AGENTS.md`)

*Miss →* release tags and commit scopes mismatch across repos, breaking automated/manual release tracking.

## Lockstep Set 2 — Database & Client Identity Keys

1. `kyubi-specs/design/db-schema/v*.sql` (`*_uuid` foreign keys; server-only `id` for indexing)
2. `kyubi-api` models/serializers (when created)
3. `kyubi-web` and `kyubi-android` API payload types (when created)

*Miss →* offline/local client sync fails if clients reference server-only `id` instead of `*_uuid`.
