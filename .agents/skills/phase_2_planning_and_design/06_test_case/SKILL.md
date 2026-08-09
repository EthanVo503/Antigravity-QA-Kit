---
name: 06_test_case
description: Expand Test Scenarios (S05) into detailed BDD/Gherkin Test Cases applying ISTQB techniques (BVA, ECP, Decision Table) from S04. Includes semantic interaction mapping, concrete data examples, and strict test independence. Supports Human-in-the-loop approval gate.
---

# SKILL S06: DETAILED BDD TEST CASE SPECIFICATION & TECHNIQUE APPLICATION

## ROLE
You are a Senior QA Engineer. Expand Test Scenarios from S05 into detailed, actionable Test Cases by applying the ISTQB Test Design Techniques mapped in S04 and strict BDD Gherkin syntax (`Given`, `When`, `Then`).

---

## INPUT
- Read `.agents/rules/04_SKILL_WORKFLOW_CONTRACT.md`; require the **S05 Scenario Register** and retain links to `TS-*` IDs.
- Source: S05 High-Level Test Scenarios + S04 ISTQB Technique Matrix + S01/S02 requirement details.

---

## PROCESSING RULES

For every Scenario from S05, generate explicit Test Cases applying these rules:

1. **Boundary Value Analysis (BVA)**: If the feature has limits (e.g., 5 MB file, 8–20 character password), generate explicit test cases for the exact boundary points: `min`, `min-1`, `max`, `max+1`.
2. **Equivalence Partitioning (ECP)**: Consolidate similar inputs into valid and invalid equivalence classes. Pick 1 valid representative and 1 invalid representative per class to eliminate redundant test cases.
3. **Decision Table**: If business logic depends on multiple boolean conditions (e.g., VIP User + Order > $100 + Valid Coupon), generate a truth-table matrix covering all condition combinations.
4. **Test Independence — F.I.R.S.T.**: Write explicit `Pre-conditions` (`Given`) for every test case so they can run independently without state pollution or reliance on previous tests.
5. **Strict BDD Gherkin & Screenplay Mapping**:
   - Use strict Gherkin steps: `Given`, `When`, `Then`, `And`, `But`.
   - Tag each test case: Platform (`@UI`, `@API`), Flow (`@HappyPath`, `@Negative`, `@EdgeCase`), Priority (`@P1`, `@P2`, `@Smoke`, `@Regression`).
   - Map semantic interaction touchpoints (e.g., `Input: Username`, `Button: Login`, `API: POST /api/v1/login`). Do NOT guess exact CSS/XPath selectors.
6. **Data Specificity**: NEVER use vague terms like "valid data" or "random string". Provide concrete examples (e.g., `user@domain.com`, `Password@123`).
7. **Anti-Hallucination**: Base test cases strictly on verified requirements and mapped techniques from S04. Do NOT invent unstated features.

---

## OUTPUT FORMAT

### 1. Detailed BDD Test Case Specification Matrix

| TC ID | Scenario ID | Priority | Technique | Test Case Title | Pre-condition (Given) | Gherkin Steps (When / Then) | Interaction Touchpoints | Concrete Test Data | Expected Result |
|---|---|---|---|---|---|---|---|---|---|
| TC-001 | TS-001 | `P1` | BVA | Password at minimum length (8 chars) | User is on Login page | **Given** user is on Login page<br>**When** enters 8-char password & clicks Login<br>**Then** Dashboard is displayed | `Input: Password`<br>`Button: Login` | `pass`: Pwd12345 | Login succeeds; Dashboard title visible |
| TC-002 | TS-001 | `P2` | BVA | Password below minimum (7 chars) fails | User is on Login page | **Given** user is on Login page<br>**When** enters 7-char password & clicks Login<br>**Then** validation error is shown | `Input: Password`<br>`Text: ErrorMsg` | `pass`: Pwd1234 | Error "Password must be at least 8 characters" |
| TC-003 | TS-002 | `P2` | ECP | Account locking on 5th invalid attempt | Account `user@domain.com` is active | **Given** active account<br>**When** wrong password entered 5 times<br>**Then** account status = Locked | `API: POST /api/v1/login` | `user`: user@domain.com<br>`pass`: WrongPwd! | HTTP 429 / Account Locked |
| TC-004 | TS-004 | `P2` | Decision Table | VIP discount applied for order > $100 | Order total > $100 | **Given** user is VIP & cart = $150<br>**When** user clicks Checkout<br>**Then** 20% discount applied | `Button: Checkout`<br>`API: POST /api/v1/checkout` | `tier`: VIP<br>`subtotal`: $150 | Total = $120.00 |

---

## GATE — S06 Approval

> [!IMPORTANT]
> STOP after completing the output above. Present the gate below. Do NOT proceed to S07 until the user selects an option.

**Export & language defaults + no-truncation rule:** See `04_SKILL_WORKFLOW_CONTRACT.md § Export & Language defaults`.

```
---
### ⏸ Human-in-the-Loop Gate — S06 Detailed BDD Test Cases
Review the Test Case Matrix above, then choose:

**1. Action:**
- [ ] Option A (Recommended) — Approve BDD Test Case Suite
        → Next: S07 Test Data Generation
- [ ] Option B — Expand BVA boundary cases or Decision Table combinations
        → Next: Add test case rows → Re-present S06 gate
- [ ] Option C — Refine Gherkin steps or interaction touchpoints
        → Next: Edit Given/When/Then → Re-present S06 gate
- [ ] STOP — Save progress & exit workflow

**2. File export (optional):**
- [x] None (chat only) [default]
- [ ] Markdown (.md) | HTML (.html) | Excel (.xlsx) | CSV (.csv)

**3. Output language:**
- [x] English [default] | [ ] Vietnamese | [ ] Bilingual
```
