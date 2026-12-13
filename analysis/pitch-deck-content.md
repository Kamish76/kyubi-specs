# Pitch Deck Content — Kyubi (`QB`)

> **Project Title:** Development of an Android-based Offline-First Proximity Alert and Micro-Discovery Widget Game using Expo, Next.js, Node.js, and Neon PostgreSQL for Local Commuters and Communities
> **Team / Startup:** `studio402`
> **Code Name / Short Code:** `Kyubi` (`QB`)
> **Academic Context:** CSci 135 (Software Engineering I), AY 2026–2027 (`2627S1`), Visayas State University
> **Editable Slide Source:** `kyubi-specs/analysis/Pitch Deck.pptx`

---

## Visual & Typography Guidelines

| Element | Recommended Font | Style & Size | Rationale |
| :--- | :--- | :--- | :--- |
| **Primary Font (Sans-Serif)** | **Calibri** | Regular / Bold | Clean geometric sans-serif installed across Windows, macOS, PowerPoint, and Google Slides for crisp projection legibility. |
| **Secondary Font (Serif)** | **Georgia** | Italic / Regular | High-legibility serif reserved for the tagline, editorial callouts, and compact source footnotes. |
| **Slide Titles** | Calibri Bold | **36–40 pt** *(baseline: 32–40 pt bold)* | Immediate visual hierarchy on 16:9 widescreen (`13.333" × 7.5"`). |
| **Tagline** | Georgia Italic | **22 pt** *(baseline: 18–24 pt)* | Distinct voice under the cover title without crowding. |
| **Section Headings** | Calibri Bold | **24–28 pt** *(baseline: 24–32 pt)* | Scannable card headers and chart titles. |
| **Body / Key Points** | Calibri Regular / Bold | **18–22 pt** *(baseline: 18–24 pt, never < 18 pt)* | Short, large key points instead of paragraphs or dense bullets. |
| **Footnotes / Sources** | Georgia / Calibri | **10–11 pt** *(baseline: 10–12 pt)* | Non-intrusive artifact and APA citations at the bottom edge. |

**Color Palette:** Deep Navy (`#0F172A`) primary headers & cover canvas, Crisp Off-White (`#F8FAFC`) content canvas, Slate (`#1E293B`) body text, Amber-Orange (`#F97316`) action/highlight accent, Emerald (`#10B981`) verified/positive-metric accent.

---

## Seven-Slide Content Plan (Required Order)

### Slide 1 — Project Name, Tagline, and Team Contact
- **Title (`40 pt bold`):** `Kyubi (QB)`
- **Subtitle / Badge (`20 pt bold`):** `studio402  |  CSci 135 Software Engineering I`
- **Tagline (`22 pt italic`):** *"Offline-first proximity alerts & micro-discovery—verified by the crowd, without tracking you."*
- **Key Highlights (`18 pt`):** Android Widget • Offline SQLite Sync • Zero Server GPS Trails • Privacy by Design
- **Team Contact (`18 pt`):**
  - **Author:** Jabez Rafael Abella (`BSCS-3`, Visayas State University)
  - **Email:** `jabezrafael1@gmail.com`
  - **Specs Repository:** `https://github.com/Kamish76/kyubi-specs`
- **Visual:** Clean dark-navy cover with geometric proximity pulse-ring vector graphic.
- **Footnote (`10 pt`):** Grounded in `analysis/business-logic-v1.1.md`, `planning/feasibility-analysis.md`, and `analysis/Manuscript Draft.docx`.

---

### Slide 2 — Problem
- **Title (`34 pt bold`):** `The Problem: Blind, Costly & Invasive Local Updates`
- **Large Key Points (3 Visual Problem Cards, `24 pt` headings / `18–19 pt` body):**
  1. **Commute & Flood Blind Spots**
     - Philippine commuters rely on noisy chats for informal transit routes & street-level monsoon floods missing from commercial maps.
  2. **High Data & Battery Drain**
     - Broadband gaps keep mobile data costly for students and rural users; continuous GPS polling drains batteries fast.
  3. **Surveillance & Rumor Risks**
     - Always-on tracking exposes movement trails; unmoderated feeds spread rumors; RA 10173 & NPC Circulars 2023-04/06 mandate explicit consent.
- **Visual:** 3-pillar problem cards + STEEPLE Evidence Summary Strip (`35 verified findings` across `7 STEEPLE factors` — Social, Technological, Economic, Environmental, Political, Legal, Ethical).
- **Footnote (`10 pt`):** Sources: `planning/sense-making.md` — Fraginal et al. (2024), Manguan et al. (2026), Lagmay et al. (2024), World Bank (2024), Shevchenko & Reips (2024), Gruteser & Liu (2004), Godel et al. (2021), RA 10173 (2012), NPC Circulars 2023-04 & 2023-06.

---

### Slide 3 — Solution
- **Title (`34 pt bold`):** `The Solution: Kyubi Offline-First Widget Ecosystem`
- **Large Key Points (3 MVP Pillars on Left, `24 pt` headings / `18 pt` body):**
  1. **Offline SQLite + OS Geofencing**
     - Caches nearby pings locally (`*_uuid` keys); on-device geofencing (`≥100 m`, `~1–2% battery/day`), zero server GPS trails.
  2. **1-Tap Widget & Crowd Verify**
     - Glanceable Android widget & alerts with offline-queued `Legit` / `Gone` taps (`≥3` unique votes verify or expire; `150 m` dedup; `2h–4h` TTL).
  3. **Privacy & Non-Monetary XP**
     - Coarse zone snapping, default-off opt-in consent, `kyubi-web` moderation hits, and capped personal XP (`+10` to `+50 XP/ping`) for Scout cosmetics.
- **Visual (Right):** Schematic **Android Home-Screen Widget & 4-Component Offline-First Mockup** (`kyubi-android` Expo + `kyubi-api` Node.js + Neon PostgreSQL + `kyubi-web` Next.js), explicitly labeled *Schematic MVP Mockup (Implementation in CSci 136)*.
- **Footnote (`10 pt`):** Sources: `analysis/business-logic-v1.1.md`, `analysis/business-requirements.md` (9 MVP URs / 16 FRs), `analysis/use-case-model.md` (9 UCs / 16 sub-UCs / 8 actors).

---

### Slide 4 — Market Opportunity
- **Title (`34 pt bold`):** `Market Opportunity: Commuter Pilot to LGU Scale`
- **Large Key Points (Left, `24 pt` headings / `18 pt` body):**
  - **Pilot Beachhead:** Baybay City, Leyte — VSU Visca campus & adjacent commuter corridors, architected to scale across Philippine communities.
  - **Approved Adoption Targets:**
    - **Years 1–2:** `200` Kyubi Plus subs + `800` cosmetic packs/yr.
    - **Years 3–5:** `1,000` subs + `3,000` packs/yr + `3` LGU/logistics API partners.
    - **Years 6–10:** `8` B2B partners on opt-in Zone Pulse API.
  - **Macro Demand Signals:** Unmapped transit (Manguan et al., 2026), MSME local discovery gaps (Oikawa et al., 2025), participatory flood alerts (Lagmay et al., 2024).
- **Visual (Right):** High-DPI **Approved Adoption Ramp Chart** (Y1–2 Early → Y3–5 Scale → Y6–10 Enterprise) strictly from `planning/feasibility-analysis.md`.
- **Footnote (`10 pt`):** Sources: `planning/feasibility-analysis.md`, `planning/sense-making.md`, `analysis/Manuscript Draft.docx`. *Flag: Quantitative Baybay SOM headcount & competitor share pending field survey.*

---

### Slide 5 — Business Model
- **Title (`34 pt bold`):** `Business Model: Lean Freemium + Opt-In B2B API`
- **3 Traceable Revenue Streams (Top Cards, `22 pt` bold / `18 pt` body):**
  1. **Kyubi Plus** — `PHP 49 / mo` (`PHP 117.6K/yr` Y1–2 → `PHP 588K/yr` Y3–10) via GCash, Maya, Google Play.
  2. **Cosmetic Packs** — `PHP 75 / pack` (`PHP 60K/yr` Y1–2 → `PHP 225K/yr` Y3–10) for Scout widget themes.
  3. **Opt-In Zone Pulse API** — `PHP 150K/yr` × 3 (Y3–5) → `PHP 180K/yr` × 8 (`PHP 1.44M/yr` Y6–10) for LGUs & logistics.
- **Visual (Bottom Left):** High-DPI **Annual Revenue Mix Stacked Bar Chart** (`PHP 177.6K` Y1–2 → `PHP 1.26M` Y3–5 → `PHP 2.25M` Y6–10).
- **Financial Viability Strip (Bottom Right, `18–20 pt`):**
  - **Year 0 Setup:** `PHP 37,700`
  - **Base Conservative NPV (10%):** `+PHP 381,188`
  - **First Net-Positive Year:** `Year 3` *(Payback: Year 9)*
  - **Conventional Tech Benchmark:** `+PHP 1,554,194` *(Payback: Year 3)*
- **Footnote (`10 pt`):** Source: `planning/feasibility-analysis.md` (Year 0–10 PHP Cost-Benefit CSV). Sensitivity note: `-25%` adoption or `1-yr` delay turns Base NPV negative; lean Y1–3 discipline is critical.

---

### Slide 6 — Team
- **Title (`34 pt bold`):** `Team & Execution Capability: studio402`
- **3 Documented Founding Roles (Top Cards, `22 pt` bold / `18 pt` body):**
  1. **Business Lead** — Compliance (RA 10173 / NPC), monetization, LGU & logistics partner onboarding.
  2. **Technical Lead** — Node.js mediating API (`kyubi-api`), Next.js portal (`kyubi-web`), vendor-neutral Neon PostgreSQL DDL (`v1.0.0.sql`).
  3. **Android Developer** — Expo mobile app (`kyubi-android`), offline SQLite cache, OS geofencing, home-screen widget.
- **Verified Execution Plan (Bottom Left, `18–20 pt`):**
  - **CSci 135 Author:** Jabez Rafael Abella (`BSCS-3`, VSU) — completed all 4 repos' specs, schema, modeling & estimation.
  - **Sized Scope:** `153 CFP` (COSMIC) / `193 UFP` (FPA) / `252.0 SFP`.
  - **Effort:** `459.0 person-hours` (`12.8 weeks` at `3 devs × 12 hrs/wk`, nominal `3.0 hrs/CFP`).
- **Visual (Bottom Right):** High-DPI **COSMIC Effort Breakdown Bar** (`Back-end: 101 CFP / 303h`, `Android: 32 CFP / 96h`, `Web: 20 CFP / 60h`).
- **Footnote (`10 pt`):** Sources: `planning/feasibility-analysis.md`, `analysis/project-estimation-cosmic.md`, `analysis/Manuscript Draft.docx` (Sec. 7.1). *Flag: Co-founder assignments & measured velocity baseline pending CSci 136 team formation.*

---

### Slide 7 — Call to Action
- **Title (`36 pt bold`):** `Ready to Build: Join the Kyubi CSci 136 Pilot`
- **Large Key Points (3 Action Cards, `24 pt` headings / `18–19 pt` body):**
  1. **Approve MVP Specs**
     - Greenlight `kyubi-specs` baseline (`153 CFP`, `v1.0.0.sql`) to launch the `12.8-week` CSci 136 build.
  2. **Join the VSU / Baybay Pilot**
     - Test the offline-first Android widget during alpha/beta (`AQB.01.0.001a` → `AQB.01.0.001b`).
  3. **Co-Design Zone Pulse**
     - Partner with Baybay City LGUs, campus groups & local logistics on opt-in hazard & commute feeds.
- **Contact & Repository Strip (`18–20 pt`):**
  - **Contact:** Jabez Rafael Abella (`studio402`) — `jabezrafael1@gmail.com`
  - **Specifications:** `https://github.com/Kamish76/kyubi-specs`
- **Visual:** Clean 3-stage launch roadmap bar (`1. Approve Specs` → `2. 12.8-Wk MVP Build` → `3. Baybay / VSU Pilot`).
- **Footnote (`10 pt`):** Sources: `analysis/Manuscript Draft.docx`, `planning/feasibility-analysis.md`, `development/git-guidelines.md`.

---

## Artifact Traceability Matrix

| Slide | Slide Topic | Supporting Approved Repository Artifacts |
| :---: | :--- | :--- |
| **1** | Project Name, Tagline & Contact | `analysis/business-logic-v1.1.md`, `planning/feasibility-analysis.md`, `analysis/Manuscript Draft.docx` |
| **2** | Problem (Sense-Making Findings) | `planning/sense-making.md` (35 STEEPLE findings), `analysis/Manuscript Draft.docx` (Ch. 1–2) |
| **3** | Solution (MVP Features & Use Cases) | `analysis/business-logic-v1.1.md`, `analysis/business-requirements.md`, `analysis/use-case-model.md`, `design/db-schema/v1.0.0.sql` |
| **4** | Market Opportunity | `planning/sense-making.md`, `planning/feasibility-analysis.md`, `analysis/Manuscript Draft.docx` (Sec. 1.5–1.6) |
| **5** | Business Model | `planning/feasibility-analysis.md` (Year 0–10 PHP Cost-Benefit CSV & sensitivity notes) |
| **6** | Team & Execution Capability | `planning/feasibility-analysis.md` (3 founding roles), `analysis/project-estimation.md`, `analysis/project-estimation-sfp.md`, `analysis/project-estimation-cosmic.md`, `analysis/Manuscript Draft.docx` (Sec. 7.1) |
| **7** | Call to Action | `analysis/Manuscript Draft.docx`, `planning/feasibility-analysis.md`, `development/git-guidelines.md` |

---

## Missing Evidence & Verification Flags (Zero-Invention Policy)

Per the LE3 directive to flag missing evidence rather than invent numbers from memory:

1. **Slide 3 — Live Application Screenshots:** `kyubi-android`, `kyubi-web`, and `kyubi-api` are specification-stage repositories (implementation begins in CSci 136). Slide 3 uses a clean **schematic Android widget & offline-first architecture mockup**, clearly labeled as a schematic so live screenshots can replace it once built.
2. **Slide 4 — Quantitative TAM / SAM / SOM Headcount & Competitor Market Share:** `kyubi-specs/` documents the Baybay City / VSU Visca pilot locale, qualitative STEEPLE demand signals, and approved feasibility adoption targets (`200 → 1,000` subscribers; `3 → 8` B2B partners), but does **not** yet contain a PSA census commuter headcount survey or quantified competitor market-share data. Flagged for local field survey before external investor pitching.
3. **Slide 6 — Co-Founder Assignments, Credentials & Historical Velocity:** CSci 135 is an individual proposal authored by **Jabez Rafael Abella** under `studio402`. The three founding roles (`Business Lead`, `Technical Lead`, `Android Developer`) are documented in `planning/feasibility-analysis.md`, while remaining teammate assignments, resumes/portfolios, and calibrated sprint velocity (replacing the nominal `3.0 hrs/CFP` assumption) are pending CSci 136 team formation.
