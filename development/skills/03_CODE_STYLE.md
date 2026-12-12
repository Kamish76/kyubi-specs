# 03 — Code Style & Commit Conventions

**Purpose:** Coding, documentation, and commit message standards across all four `Kyubi` repositories.

**Confidence note:** verified against `kyubi-specs/development/git-guidelines.md` and `handoff.md` on 2026-11-17. Language-specific linters are not yet configured (no source code exists yet). The code wins (see 16).

## Comment & Documentation Philosophy

- Comment **why**, not **what**: explain the invariant, constraint, or failure prevented.
- Keep docs concise and concrete: name exact file paths, table names, and commands.

## Commit Message Standard (from `kyubi-specs/development/git-guidelines.md`)

- **Required first line:** `scope: Imperative summary`
  - Imperative mood, sentence case, no trailing period, **≤ 50 characters**. *Miss →* truncated logs and rejected/non-compliant history.
  - Preferred scopes: `kyubi-specs/<feature>:`, `kyubi-web/<feature>:`, `kyubi-api/<feature>:`, `kyubi-app/<feature>:`, or repo-level `kyubi-specs:`, `kyubi-web:`, `kyubi-api:`, `kyubi-app:`.
  - Spec-kind scopes allowed in `kyubi-specs`: `requirements`, `design`, `schema`, `contracts`.
- **AI Author Exclusion:** Never add any AI agent as author of commits, tags, releases, or PRs. *Miss →* violates course/repo attribution policy.
