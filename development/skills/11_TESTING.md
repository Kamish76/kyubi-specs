# 11 — Testing

**Purpose:** Testing responsibilities by branch stage and current test coverage.

**Confidence note:** verified against `kyubi-specs/development/git-guidelines.md` on 2026-11-17. No test suites exist yet (greenfield). The code wins (see 16).

## Stage Responsibilities

- `main`: Developer unit tests.
- `beta`: QA system testing against major product claims.
- `release`: Independent integration testing (`a`, `b`, `rc` candidates) on published bundles only.

## Current Coverage

None yet (`0` code files across `kyubi-web`, `kyubi-api`, `kyubi-android`). Update this section as test runners are added.
