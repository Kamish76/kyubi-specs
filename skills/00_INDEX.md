# 00 — Skills Index

**Purpose:** Reading order by task, inventory of all skills documents, contribution rules, and changelog.

**Confidence note:** verified against greenfield workspace state (no prior commits) on 2026-11-17. The code wins (see 16).

## Reading Order by Task

| Task | Read in order |
|---|---|
| Onboarding / orientation | `01_ARCHITECTURE` -> `02_PROJECT_STRUCTURE` -> `16_ENGINEERING_PRINCIPLES` |
| Writing or reviewing code/specs | `03_CODE_STYLE` -> `04_CHANGE_RULES` -> `09_SECURITY` |
| Schema or API design | `07_DATABASE` -> `08_API` -> `04_CHANGE_RULES` |
| Debugging or incidents | `05_DEBUGGING_PLAYBOOK` -> `06_FAILURE_STORIES` -> `15_KNOWN_LIMITATIONS` |
| Releasing or tagging | `10_DEPLOYMENT` -> `../git-guidelines.md` -> `14_DEVELOPER_WORKFLOWS` |

## Document Inventory

| File | Topic | Last Verified |
|---|---|---|
| `INBOX.md` | Unprocessed contributor notes | 2026-11-17 |
| `01_ARCHITECTURE.md` | Ecosystem model, boundaries, and ADRs | 2026-11-17 |
| `02_PROJECT_STRUCTURE.md` | Multi-repo layout and naming rules | 2026-11-17 |
| `03_CODE_STYLE.md` | Comment, doc, and commit conventions | 2026-11-17 |
| `04_CHANGE_RULES.md` | Cross-repo lockstep sets | 2026-11-17 |
| `05_DEBUGGING_PLAYBOOK.md` | Logs and symptom diagnostics | 2026-11-17 |
| `06_FAILURE_STORIES.md` | Incident reconstructions | 2026-11-17 |
| `07_DATABASE.md` | Supabase PostgreSQL & local UUID rules | 2026-11-17 |
| `08_API.md` | Backend API contracts and routes | 2026-11-17 |
| `09_SECURITY.md` | Privacy-by-design & auth boundaries | 2026-11-17 |
| `10_DEPLOYMENT.md` | Promotion & release tagging workflow | 2026-11-17 |
| `11_TESTING.md` | Stage gates and test expectations | 2026-11-17 |
| `12_PERFORMANCE.md` | Limits and hot-path notes | 2026-11-17 |
| `13_DEPENDENCIES.md` | Dependency policy and rejections | 2026-11-17 |
| `14_DEVELOPER_WORKFLOWS.md` | Common setup and sync recipes | 2026-11-17 |
| `15_KNOWN_LIMITATIONS.md` | Current greenfield gaps | 2026-11-17 |
| `16_ENGINEERING_PRINCIPLES.md` | Proven ecosystem rules | 2026-11-17 |

## How to Contribute

Add rough notes to `INBOX.md` or edit the target `NN_TOPIC.md` directly. Every rule must name what breaks if ignored; never commit secrets.

## Changelog

- **2026-11-17:** Initial skills baseline generated from `handoff.md` for `studio402` / `Kyubi` (`QB`).
