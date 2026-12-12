# 16 — Engineering Principles

**Purpose:** Proven, quotable rules governing the `Kyubi` (`QB`) ecosystem.

**Confidence note:** verified against `handoff.md`, `kyubi-specs/development/git-guidelines.md`, and `CSci 135 - 02 LT2 Software Planning and Analysis.pdf` on 2026-11-17. The code wins.

1. **Every rule names what breaks.** A constraint without a concrete failure mode is noise (`handoff.md`).
2. **Mediate all client data through `kyubi-api`.** Clients never bypass the API to hit Supabase directly, preserving privacy and aggregation guarantees (`01_ARCHITECTURE`, `09_SECURITY`).
3. **Use `*_uuid` for every cross-system foreign key.** Server `id` is for indexing only (`07_DATABASE`).
4. **Never commit secrets or attribute commits to AI.** Public repos and course rules forbid both (`03_CODE_STYLE`, `09_SECURITY`).
5. **Trust the code over any document, including this one.**
