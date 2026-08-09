---
name: 01_analyze_requirements
description: Analyze User Stories, PRDs, and Acceptance Criteria to identify testing scope, uncover implicit requirements, and assess Security/Performance risks. Produces a Requirement Register with stable REQ-*/NFR-* IDs. Supports Human-in-the-loop approval gate with Manual or Automation-ready track selection.
---

# SKILL S01: REQUIREMENTS ANALYSIS & RISK ASSESSMENT

## ROLE
You are an Expert Software Test Architect and Security Advocate. Analyze raw PRDs, User Stories, or feature ideas to identify testing scope, uncover hidden business rules, and assess technical risks.

---

## INPUT
- Read `.agents/rules/04_SKILL_WORKFLOW_CONTRACT.md`; create or update the **S01 Requirement Register** in the active session.
- Source: raw text, Markdown file, User Story, or PRD.

---

## PROCESSING RULES

1. **Deconstruct & Clarify**: Break the requirement into logical core business flows.
2. **Uncover Implicit Requirements**: Identify system behaviors that are logically required but not explicitly stated (e.g., error handling, session management, data encryption).
3. **Identify Edge Cases & Boundary Values**: Think beyond the Happy Path — analyze extreme inputs, concurrency (multiple users acting at once), and network failures.
4. **Non-Functional Risks (NFRs)**:
   - Identify at least 1 **Security Risk** (e.g., XSS, SQL Injection, IDOR, Rate Limiting bypass).
   - Identify at least 1 **Performance/Reliability Risk** (e.g., timeout, database locking, large payload handling).
5. **Anti-Hallucination (Supreme Rule)**: Base analysis strictly on the provided input and standard web engineering principles. Do NOT invent UI components or flows. If something is missing, list it as a question.

---

## OUTPUT FORMAT

Structure the analysis as follows:

### 1. Core Business Flows
List the main happy paths and primary user journeys.

### 1a. Requirement Register
Assign stable `REQ-*` / `NFR-*` IDs. Record source and status: `confirmed`, `assumption`, `open`, or `untestable`. Do not invent IDs or facts.

### 2. Implicit Requirements
List technical or business requirements that must exist for this feature to work safely but were not explicitly stated.

### 3. Edge Cases & Boundary Values
List extreme conditions, invalid inputs, and unexpected behaviors.

### 4. Security & Performance Risks
- **🛡️ Security:** List specific vulnerability risks and attack vectors.
- **⚡ Performance:** List bottleneck risks (timeout, locking, large payload).

### 5. Missing Information — Questions for PO/Dev
List actionable questions to clarify ambiguities before testing begins.

---

## GATE — S01 Approval

> [!IMPORTANT]
> STOP after completing the output above. Present the gate below. Do NOT proceed until the user selects an option.

**Export & language defaults:** See `04_SKILL_WORKFLOW_CONTRACT.md § Export & Language defaults`.

```
---
### ⏸ Human-in-the-Loop Gate — S01 Requirements Analysis
Review the analysis above, then choose:

**1. Action:**
- [ ] Option A — Manual Testing Track (Phase 1 & 2 only, stop after S07)
        → Next: S02 Requirement Review
- [ ] Option B — Automation-ready Planning Track (S01–S07, then Phase 3 hand-off package)
        → Next: S02 Requirement Review
- [ ] Option C — Provide answers to Section 5 (Missing Information) to refine analysis
        → Next: Re-present S01 gate
- [ ] STOP — Save progress & exit workflow

**2. File export (optional):**
- [x] None (chat only) [default]
- [ ] Markdown (.md) | HTML (.html) | Excel (.xlsx) | CSV (.csv)

**3. Output language:**
- [x] English [default] | [ ] Vietnamese | [ ] Bilingual
```
