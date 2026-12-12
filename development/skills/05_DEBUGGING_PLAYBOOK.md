# 05 — Debugging Playbook

**Purpose:** Log locations, known error symptoms, and diagnostic commands.

**Confidence note:** verified against greenfield repo state on 2026-11-17. No application runtime exists yet. The code wins (see 16).

## Status

This document barely applies yet because `kyubi-api`, `kyubi-web`, and `kyubi-android` have no runtime code or deployed logs.

## Workspace Git Diagnostics

- Check status across all 4 repos: `for d in kyubi-specs kyubi-web kyubi-api kyubi-android; do echo "=== $d ==="; git -C "$d" status -sb; done`
- Check parent workspace Triad pre-commit hook: `.git/hooks/pre-commit` (blocks direct commits on `main`/`master`/`dev` in the parent `Kyubi/` repo).
