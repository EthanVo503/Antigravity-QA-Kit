---
name: qa_agent_workflow
description: Interactive human-in-the-loop QA workflow for manual testing through S01--S07, with one approval gate per skill, traceable session artifacts, and optional exports.
---

# HUMAN-IN-THE-LOOP QA WORKFLOW (MANUAL TESTING)

This document defines the collaborative workflow between the **Test Architect / User** and **AI Agent (Antigravity)** through S01–S07. Read `.agents/rules/04_SKILL_WORKFLOW_CONTRACT.md` before starting.

---

## 1. SEQUENCE DIAGRAM

```mermaid
sequenceDiagram
    participant Architect as Test Architect / User
    participant Agent as AI Agent (Antigravity)

    Note over Architect, Agent: Phase 1 & 2: Requirements, Planning & Design
    Architect->>Agent: 1. Provide User Story
    Agent-->>Architect: 2. Execute one approved skill at a time (S01 → S07)

    Agent-->>Architect: 3. Deliver Complete Manual Test Suite (Scenarios, Test Cases, Test Data)
    Note over Architect, Agent: Process completed for Manual QA execution
```

---

## 2. WORKFLOW SCOPE

> [!IMPORTANT]
> **Manual Testing Workflow**: Executes Phase 1 (S01, S02) and Phase 2 (S03–S07). Ends cleanly after S07 with a complete test suite (test plan, scenarios, BDD test cases, and synthetic test data) ready for manual QA execution.

---

## 3. MANDATORY HUMAN-IN-THE-LOOP GATE PROTOCOL

> [!CAUTION]
> **STRICT ADHERENCE FROM REQUIREMENT RECEIPT**: The workflow MUST be strictly followed from the moment a requirement (User Story / Jira Ticket) is received. Bypassing phases, jumping to code generation, or skipping S01→S07 is STRICTLY FORBIDDEN unless the user explicitly approves it via a gate option.

> [!IMPORTANT]
> **IRON PROTOCOL** — At EVERY step the AI Agent MUST:
> 1. **Stop execution** and wait for explicit confirmation.
> 2. **Present gate options** (A, B, C, STOP) with clear next steps.
> 3. **Proceed ONLY WHEN** an option is explicitly selected (Except in explicitly requested FAST-TRACK MODE).

### FAST-TRACK MODE
If the user explicitly requests "Fast-Track Mode" or "Chạy tự động", the agent will execute all steps (S01 to S07) sequentially without stopping at gates. The agent MUST automatically select the option that provides the most detailed and comprehensive result (e.g., Option A or M1) to ensure full testing coverage.

---

## 4. PHASE-BY-PHASE INTERACTIVE WORKFLOW

### Phase 1 & 2 — S01 to S07 (one approved skill per turn)

**S01, S02, S03**: Analyze the User Story, check `.agents/rules/`, maintain session artifacts, render one skill output, and stop at its gate.

**S04 to S07**: Execute each skill only after approval at the preceding gate. Upon completion of S07, deliver the complete Manual Test Suite → offer Cleanup → end workflow.

---

## 5. POST-COMPLETION CLEANUP PROTOCOL

> [!IMPORTANT]
> After ANY skill step completes with **STOP** or reaches end of track, the Agent MUST offer the Cleanup step before terminating the session.

### Cleanup Options

- **CLEAN-SAFE** *(Recommended)*: Delete temp files, empty directories, compiled `.class` files, and brain temp media > 3 days.
  - Command: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode safe -Verbose`
  - Scope: Workspace temp + `.tempmediaStorage` (> 3 days) + browser scratchpad (> 7 days).

- **CLEAN-DEEP**: Safe cleanup + keep only the 1 latest HTML report per story in `test-output/`.
  - Command: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode deep -Verbose`

- **CLEAN-DRY**: Preview mode — list files to be deleted WITHOUT deleting. Use to verify before Safe/Deep.
  - Command: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode dry`

- **SKIP-CLEANUP**: Skip cleanup and end session immediately.

### Cleanup Targets

| Category | Target | Safe | Deep |
|---|---|---|---|
| Temp files | `*.tmp`, `*.temp`, `*.bak`, `*.swp`, `*.DS_Store` | ✓ | ✓ |
| Empty dirs | Empty folders (excl. `.git`, `.agents`) | ✓ | ✓ |
| Brain temp media | `.tempmediaStorage` files > 3 days old | ✓ | ✓ |
| Browser scratchpad | `brain/*/browser/` files > 7 days old | ✓ | ✓ |
| Old test reports | `test-output/` older HTML reports (keep latest per story) | ✗ | ✓ |

> [!NOTE]
> **Cleanup script location:** `scripts/cleanup.ps1` in the workspace root.
> Run from workspace root: `.\scripts\cleanup.ps1 -Mode safe`
