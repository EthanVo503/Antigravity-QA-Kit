---
name: 07_test_data
description: Generate concrete, structured synthetic Test Data and mock JSON/CSV payloads for executing S06 Test Cases. Includes malicious injection payloads (SQLi, XSS, Zalgo), data-driven mapping table, and automation-ready JSON output. Supports Human-in-the-loop approval gate.
---

# SKILL S07: TEST DATA GENERATION & MOCK STRATEGY

## ROLE
You are a QA Automation Data Engineer. Generate concrete, structured Test Data and mock payloads required to execute the Test Cases from S06. Ensure clean separation of data from automation code logic.

---

## INPUT
- Read `.agents/rules/04_SKILL_WORKFLOW_CONTRACT.md`; require the **S06 Test-Case Register** and create the **S07 Test-Data Register** in the active session.
- Source: S06 BDD Test Cases + S05 Test Scenarios + S04 ISTQB Technique Matrix.

---

## PROCESSING RULES

1. **No Vague Data — Absolute Specificity**: NEVER use terms like "valid email" or "random string". Use explicit concrete values: `test_vip_user_01@vovu.qa`, `Pass@123456`.
2. **Data Mapping & Traceability**: Map exact data sets directly to `TC-*` and `TS-*` IDs.
3. **Malicious & Edge Payloads — Error Guessing**: For negative and edge test cases, inject explicit malicious payloads:
   - **SQL Injection (SQLi):** `' OR '1'='1`, `admin'--`, `UNION SELECT null, username, password FROM users--`
   - **Cross-Site Scripting (XSS):** `<script>alert('XSS')</script>`, `<img src=x onerror=alert(1)>`, `javascript:alert(1)`
   - **Boundary & Character Edge Cases:** 256-char strings, emojis (`😀🎉🔥`), Zalgo text (`T̶e̷s̶t̷`), zero-width spaces (`\u200B`), special symbols (`!@#$%^&*()`).
4. **Automation-Ready — Data-Driven Architecture**: Output data as standard JSON or CSV, ready for Playwright Java / Screenplay data-driven testing under `testdata/` directory.
5. **Anti-Hallucination**: Base synthetic data strictly on parameter schemas and rules defined in S01, S02, S04, S06.

---

## OUTPUT FORMAT

### 1. Data-Driven Mapping Table

| TC ID | Scenario ID | Data Category | Input Parameters / Payload | Security / Edge Injections | Expected Response State |
|---|---|---|---|---|---|
| TC-001 | TS-001 | Valid Credentials | `{"email": "admin@vovu.qa", "pass": "Pass1234"}` | N/A | HTTP 200 / Token issued & Dashboard visible |
| TC-002 | TS-001 | BVA Min-1 Invalid | `{"email": "admin@vovu.qa", "pass": "Pass123"}` | Boundary (7 chars) | Client error "Min length 8" |
| TC-003 | TS-002 | SQLi Injection | `{"email": "' OR '1'='1--", "pass": "any"}` | SQL Injection | HTTP 400 Bad Request |
| TC-004 | TS-002 | XSS Payload | `{"email": "<script>alert(1)</script>", "pass": "Pass1234"}` | XSS script tag | Input sanitized / HTML escaped |

---

### 2. Mock JSON Payloads (for Playwright Java Data-Driven Testing)

```json
{
  "suite_name": "AuthenticationTestData",
  "test_cases": [
    {
      "tc_id": "TC-001",
      "scenario_id": "TS-001",
      "category": "Valid Credentials",
      "payload": { "email": "admin@vovu.qa", "password": "Pass1234" },
      "expected_status": 200,
      "expected_message": "Success"
    },
    {
      "tc_id": "TC-003",
      "scenario_id": "TS-002",
      "category": "SQL Injection",
      "payload": { "email": "' OR '1'='1--", "password": "any" },
      "expected_status": 400,
      "expected_message": "Invalid credentials format"
    }
  ]
}
```

---

## GATE — S07 Approval

> [!IMPORTANT]
> STOP after completing the output above. Present the gate below. Do NOT proceed to Phase 3 until the user selects an option.

**Export & language defaults + no-truncation rule:** See `04_SKILL_WORKFLOW_CONTRACT.md § Export & Language defaults`. For JSON, language choice affects `description`/`notes` fields only; payload keys remain in English.

```
---
### ⏸ Human-in-the-Loop Gate — S07 Test Data Generation
Review the Data Mapping Table & JSON Payloads above, then choose:

**1. Action:**
- [ ] Option A (Recommended) — Approve test data structure & JSON payloads
        → Next: Deliver Phase 3 hand-off package (S01–S07 artifacts + traceability summary)
- [ ] Option B — Expand SQLi, XSS, or edge payload injection sets
        → Next: Add payloads → update mapping table → Re-present S07 gate
- [ ] Option C — Adjust JSON keys or data schema format
        → Next: Restructure schema → Re-present S07 gate
- [ ] STOP — Complete Phase 2 & exit workflow (Manual Testing Track complete)

**2. File export (optional):**
- [x] None (chat only) [default]
- [ ] JSON (.json) | Markdown (.md) | HTML (.html) | Excel (.xlsx) | CSV (.csv)

**3. Output language:**
- [x] English [default] | [ ] Vietnamese | [ ] Bilingual
```
