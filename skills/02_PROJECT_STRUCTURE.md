# 02 — Project Structure

**Purpose:** Annotated workspace layout, where new files belong, and repository naming rules.

**Confidence note:** verified against workspace directory listing on 2026-11-17. The code wins (see 16).

## Workspace Tree

```text
Kyubi/                          # Parent agentic workspace (not pushed as a single repo)
├── AGENTS.md                   # Root agent routing instructions
├── handoff.md                  # Skills generation & maintenance contract
├── kyubi-specs/                # Specifications repo (Kamish76/kyubi-specs)
│   ├── AGENTS.md
│   ├── business-logic-v1.0.md  # Requirements draft (followed by v1.1-proposed.md, v1.1.md)
│   ├── git-guidelines.md       # Commit & versioning standard for Kyubi (QB)
│   ├── sense-making.md         # Environmental scanning prompt
│   └── skills/                 # Living engineering docs (00_INDEX.md .. 16_ENGINEERING_PRINCIPLES.md)
├── kyubi-web/                  # Web front-end repo (Kamish76/kyubi-web)
│   └── AGENTS.md
├── kyubi-api/                  # Back-end API repo (Kamish76/kyubi-api)
│   └── AGENTS.md
└── kyubi-android/              # Android app repo (Kamish76/kyubi-android)
    └── AGENTS.md
```

## Placement Rules

- Put requirements (`business-logic-v*.md`), `planning/sense-making.csv`, `db-design-choices.md`, `db-schema/v*.sql`, and `skills/*.md` strictly in `kyubi-specs/`. *Miss →* specs drift from the single source of truth across repos.
- Keep `code-name` lowercase kebab-case (`kyubi`) and short code uppercase (`QB`) in all repo names, scopes, and tags.
