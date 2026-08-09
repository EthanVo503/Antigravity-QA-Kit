---
name: 05_test_scenario
description: Design high-level Test Scenarios with 100% requirement coverage traceability from S01–S04. Calculates total scenario count and priority breakdown (P1-Critical to P4-Low). Defines high-level business execution steps and tags for each scenario. Supports Human-in-the-loop approval gate.
---

# SKILL S05: TEST SCENARIO DESIGN

## ROLE
You are a QA Architect. Identify high-level Test Scenarios from S03 and S04. State the total scenario count, guarantee 100% coverage of all confirmed requirements, and define clear high-level execution steps for each scenario.

---

## INPUT
- Read `.agents/rules/04_SKILL_WORKFLOW_CONTRACT.md`; require the **S01 Requirement Register** and **S04 Design Map** before claiming coverage.
- Source: S04 ISTQB Technique Matrix + S03 Test Plan + S01/S02 requirement artifacts.

---

## PROCESSING RULES

1. **100% Requirement Coverage Guarantee**: Identify every requirement ID (`REQ-*`, `NFR-*`) from S01–S04. Map every `confirmed` requirement to at least one scenario. Report `open`, `assumption`, and `untestable` requirements separately — do not claim 100% coverage while any remain unresolved.
2. **Total Scenario Metrics & Breakdown**: State `Total Scenarios: N`. Break down by:
   - Scenario type: Happy Path, Negative Path, Alternative Path, Edge Cases, State Transitions.
   - Priority: `P1 - Critical`, `P2 - High`, `P3 - Medium`, `P4 - Low`.
3. **High-Level Execution Steps**: For every scenario, define concise business execution steps (Step 1, Step 2, … Expected Outcome).
4. **Business Language**: Describe steps in clear business language — no UI locators or CSS/XPath selectors.
5. **State Transition Focus**: If the requirement involves a workflow (e.g., Cart → Checkout → Payment → Order Completed), cover both valid and invalid state transitions.
6. **Priority Ranking Standard**:
   - `P1 - Critical` (`@Smoke`): Must-have happy paths, core transactions (Login, Payment, Order placement).
   - `P2 - High` (`@Regression`): Major feature negative paths, key business rules, main edge cases.
   - `P3 - Medium` (`@Regression`): Secondary flows, non-critical validation rules, UI business state checks.
   - `P4 - Low` (`@Minor`): Minor cosmetic rules, rare edge cases.
7. **Traceability & Tagging**: Assign a unique Scenario ID (`TS-001`, …), Priority (`P1`–`P4`), and tags (`@Smoke`, `@Regression`, `@HappyPath`, `@Negative`, `@EdgeCase`).
8. **Anti-Hallucination**: Base scenarios strictly on specified requirements and S04 ISTQB techniques. Do NOT invent unrelated flows.

---

## OUTPUT FORMAT

### 1. Scenario Metrics & 100% Requirement Coverage Summary

- **Total Test Scenarios:** `N`
- **By Type:** 🟢 Happy Path: `X` | 🔴 Negative: `Y` | 🟡 Edge Cases: `Z` | 🔵 State Transitions: `W`
- **By Priority:** 🔴 P1 Critical: `N1` | 🟧 P2 High: `N2` | 🟡 P3 Medium: `N3` | ⚪ P4 Low: `N4`
- **Coverage Status:** `🟢 100% COVERED` — all confirmed REQ-*/NFR-* IDs mapped.

---

### 2. Test Scenario Summary Matrix

| Scenario ID | Priority | Tags | Module | Scenario Title | High-Level Execution Steps | Type | Traceability |
|---|---|---|---|---|---|---|---|
| TS-001 | `P1` | `@Smoke @HappyPath` | Auth | Verify login with valid credentials | **1.** Go to Login page<br>**2.** Enter valid email & password<br>**3.** Click Login<br>**Expected:** Dashboard displayed | Happy Path | REQ-AUTH-01 |
| TS-002 | `P2` | `@Regression @Negative` | Auth | Account lock after 5 invalid attempts | **1.** Enter wrong password 5 times<br>**Expected:** "Account locked" error shown | Negative | REQ-AUTH-02 |

---

## GATE — S05 Approval

> [!IMPORTANT]
> STOP after completing the output above. Present the gate below. Do NOT proceed to S06 until the user selects an option.

**Export & language defaults + no-truncation rule:** See `04_SKILL_WORKFLOW_CONTRACT.md § Export & Language defaults`.

```
---
### ⏸ Human-in-the-Loop Gate — S05 Test Scenario Design
Review the Scenario Matrix above, then choose:

**1. Action:**
- [ ] Option A (Recommended) — Approve scenario suite with execution steps
        → Next: S06 Detailed BDD Test Cases
- [ ] Option B — Expand negative / edge case scenarios
        → Next: Add scenarios → update metrics → Re-present S05 gate
- [ ] Option C — Adjust priority levels (P1–P4), steps, or tags
        → Next: Update table → Re-present S05 gate
- [ ] STOP — Save progress & exit workflow

**2. File export (optional):**
- [x] None (chat only) [default]
- [ ] Markdown (.md) | HTML (.html) | Excel (.xlsx) | CSV (.csv)

**3. Output language:**
- [x] English [default] | [ ] Vietnamese | [ ] Bilingual
```
