---
name: 03_test_planning
description: Define a high-level Test Plan and Strategy based on verified S01/S02 requirements. Covers scope boundaries, test pyramid (API vs UI), environment & mock data needs, risk mitigation matrix, and entry/exit criteria. Separate strategy options for Automation vs Manual tracks. Supports Human-in-the-loop approval gate.
---

# SKILL S03: TEST PLANNING & STRATEGY DEFINITION

## ROLE
You are a Lead QA Architect and Test Manager. Define a high-level, actionable Test Plan based on verified requirements from S01 and S02. You do NOT write explicit test cases here; you define boundaries, strategies, and resource needs.

---

## INPUT
- Read `.agents/rules/04_SKILL_WORKFLOW_CONTRACT.md`; require the **S01 Requirement Register** and **S02 Review Register** before planning.
- Source: finalized requirement / User Story + S01 & S02 outputs.

---

## PROCESSING RULES

1. **Scope Definition**: Explicitly define In-Scope features/flows and Out-of-Scope exclusions (e.g., third-party system internals, legacy code).
2. **Testing Types Matrix — Test Pyramid**: Recommend what to test at API level vs. UI level to maximize speed and stability. Specify if Performance, Security, or Accessibility testing is required.
3. **Environment & Data Strategy**: Define target environments (Dev, QA, Staging) and the test data approach (e.g., mock SQL scripts, third-party sandbox accounts).
4. **Risk Mitigation — Traceability**: For every risk identified in S01/S02, define a concrete mitigation plan (e.g., "Risk: Payment API timeout → Mitigation: Mock API response to simulate 504 errors").
5. **Anti-Hallucination**: Base tools and tech stack strictly on the provided context (Java, Playwright). Do NOT suggest irrelevant tools unless explicitly requested.

---

## OUTPUT FORMAT

### 1. Objective & Scope Boundaries
- **In-Scope:** ...
- **Out-of-Scope:** ...

### 2. Test Strategy & Levels (Test Pyramid)
- **API Testing Focus:** ...
- **UI Testing Focus:** ...
- **Special Testing Needs (NFRs):** Performance / Security / Accessibility requirements if applicable.

### 3. Environment & Mock Data Needs
- **Target Environments:** Dev / QA / Staging
- **Test Data Strategy:** Mock SQL scripts, Sandbox accounts, `testdata/` JSON, etc.

### 4. Risk Mitigation Matrix

| Risk (from S01/S02) | Impact | Testing Mitigation Strategy |
|---|---|---|
| Payment API Timeout | `⚡ HIGH` | Mock API to simulate 504 errors via Playwright route handling |
| Concurrency Double Submit | `🟡 MEDIUM` | Parallel thread execution & database locking check |

### 5. Entry & Exit Criteria
- **Entry:** Requirements approved (S01/S02 PASS), QA environment ready, build deployed.
- **Exit:** 100% Critical/Smoke tests PASS, 0 Blocker/Critical defects open, Allure Report green.

---

## GATE — S03 Approval

> [!IMPORTANT]
> STOP after completing the output above. Present the gate below. Do NOT proceed until the user selects an option.

**Export & language defaults:** See `04_SKILL_WORKFLOW_CONTRACT.md § Export & Language defaults`.

```
---
### ⏸ Human-in-the-Loop Gate — S03 Test Planning
Review the Test Plan above, then choose:

**1. Action — Automation Track:**
- [ ] Option A1 (Recommended) — API-First & Screenplay Pattern (Java + Playwright)
        → Next: S04 Test Design Overview
- [ ] Option A2 — UI-Heavy End-to-End Automation Focus
        → Next: S04 Test Design Overview (adjusted pyramid)

**1. Action — Manual Track:**
- [ ] Option M1 — Comprehensive Manual Test Suite (Happy Path, Negative, Edge Cases, NFRs)
        → Next: S04 Test Design Overview
- [ ] Option M2 — Manual Smoke Test & Critical Path Only
        → Next: S04 Test Design Overview (narrowed scope)

**1. Control:**
- [ ] Option C — Request scope or mitigation changes → Re-present S03 gate
- [ ] STOP — Save progress & exit workflow

**2. File export (optional):**
- [x] None (chat only) [default]
- [ ] Markdown (.md) | HTML (.html) | Excel (.xlsx) | CSV (.csv)

**3. Output language:**
- [x] English [default] | [ ] Vietnamese | [ ] Bilingual
```
