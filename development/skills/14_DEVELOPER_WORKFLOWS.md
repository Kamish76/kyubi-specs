# 14 — Developer Workflows

**Purpose:** Step-by-step recipes for common multi-repo tasks in the `Kyubi` workspace.

**Confidence note:** verified against `AGENTS.md` and `kyubi-specs/development/git-guidelines.md` on 2026-11-17. The code wins (see 16).

## Recipe 1 — Atomic Multi-Repo Commit & Push

1. Check status in each repo (`kyubi-specs`, `kyubi-web`, `kyubi-api`, `kyubi-android`).
2. Stage and commit **separately per repo** using `scope: Imperative summary` (≤ 50 chars, no AI author). *Miss →* `git-guidelines.md` violation or mixed-repo history.
3. Push each modified repo (`git -C <repo> push -u origin main`).
4. Add what surprised you to `INBOX.md`.
