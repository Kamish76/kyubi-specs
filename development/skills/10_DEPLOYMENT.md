# 10 — Deployment & Release

**Purpose:** Maturity-based branching, promotion gates, and weekly release tagging across `Kyubi` repos.

**Confidence note:** verified against `kyubi-specs/development/git-guidelines.md` on 2026-11-17. The code wins (see 16).

## Branching & Promotion

`main` (Development / unit tests) -> `beta` (QA / system tests) -> `release` (Bundled release / integration tests) -> Production

## Release Tag Format

`<prefix>.0X.Y.00Z[a|b|rc]` — where `<prefix>` is `WQB` (`kyubi-web`), `BQB` (`kyubi-api`), `AQB` (`kyubi-android`), or `SQB` (`kyubi-specs`).

- First expected tags: `SQB.01.0.001`, `WQB.01.0.001`, `BQB.01.0.001`, `AQB.01.0.001`.
- Never tag an ongoing ISO week before **Friday 5:00 PM** local time.
- Never tag from `main` or `beta`; pre-release/release tags go only on `release` (or per `git-guidelines.md` rules for `kyubi-specs`). *Miss →* unverified builds get marked as release candidates.
