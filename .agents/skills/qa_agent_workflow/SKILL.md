---
name: qa_agent_workflow
description: Interactive human-in-the-loop QA workflow for manual and automation-ready planning through S01--S07, with one approval gate per skill, traceable session artifacts, optional exports, and a clearly separated future automation hand-off.
---

# HUMAN-IN-THE-LOOP QA WORKFLOW (MANUAL & AUTOMATION TRACKS)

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

    alt Manual Testing Track (Phase 1 & 2 only)
        Agent-->>Architect: 3. Deliver Complete Manual Test Suite (Scenarios, Test Cases, Test Data)
        Note over Architect, Agent: Process completed for Manual QA execution
    else Automation-ready Planning Track
        Note over Architect, Agent: Phase 3–5 skills are not installed
        Agent-->>Architect: 4. Deliver approved S01–S07 artifacts + Phase 3 hand-off package
    end
```

---

## 2. TRACK SELECTION

> [!IMPORTANT]
> **Track 1 — Manual Testing Track**: Executes Phase 1 (S01, S02) and Phase 2 (S03–S07). Ends cleanly after S07 with a complete test suite (test plan, scenarios, BDD test cases, synthetic test data) ready for manual QA execution.
>
> **Track 2 — Automation-ready Planning Track**: Executes Phase 1 and Phase 2 through S07, then delivers a Phase 3 hand-off package (approved specs + traceability + test data). Does not execute Phases 3–5 because no executable skills for those phases are installed.

---

## 3. MANDATORY HUMAN-IN-THE-LOOP GATE PROTOCOL

> [!CAUTION]
> **STRICT ADHERENCE FROM REQUIREMENT RECEIPT**: The workflow MUST be strictly followed from the moment a requirement (User Story / Jira Ticket) is received. Bypassing phases, jumping to code generation, or skipping S01→S07 is STRICTLY FORBIDDEN unless the user explicitly approves it via a gate option.

> [!IMPORTANT]
> **IRON PROTOCOL** — At EVERY step the AI Agent MUST:
> 1. **Stop execution** and wait for explicit confirmation.
> 2. **Present gate options** (A, B, C, STOP) with clear next steps.
> 3. **Proceed ONLY WHEN** an option is explicitly selected.

---

## 4. PHASE-BY-PHASE INTERACTIVE WORKFLOW

### Phase 1 & 2 — S01 to S07 (one approved skill per turn)

**S01, S02, S03**: Analyze the User Story, check `.agents/rules/`, maintain session artifacts, render one skill output, and stop at its gate. Track selection (Manual or Automation-ready) is confirmed at the S01 gate.

**S04 to S07**: Execute each skill only after approval at the preceding gate. At S07:
- *Manual Track*: Deliver the complete Manual Test Suite → offer Cleanup → end workflow.
- *Automation-ready Track*: Deliver the Phase 3 hand-off package (all approved S01–S07 artifacts) → offer Cleanup → end workflow.

### Phase 3 — Future Implementation Hand-off (NOT INSTALLED)

Do not generate Phase 3 code from this workflow. State that an executable Phase 3 skill is required and hand over the approved S01–S07 artifacts.

**Gate options at hand-off:**
- **Option A**: End with the Phase 3 hand-off package.
- **Option B**: Request or install an executable Phase 3 skill before beginning implementation.

### Phase 4 & 5 — Not Implemented as Skills

Do not imply that CI/CD integration or self-healing will run from this workflow. Add executable skills first, then define their gates and artifact inputs.

---

## 5. POST-COMPLETION CLEANUP PROTOCOL

> [!IMPORTANT]
> After ANY skill step completes with **STOP** or reaches end of track, the Agent MUST offer the Cleanup step before terminating the session.

### Cleanup Options

- **CLEAN-SAFE** *(Recommended)*: Delete temp files, empty directories, compiled `.class` files, and brain temp media > 3 days.
  - Command: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode safe -Verbose`
  - Scope: Workspace temp + Maven `target/` + `.tempmediaStorage` (> 3 days) + browser scratchpad (> 7 days).

- **CLEAN-DEEP**: Safe cleanup + keep only the 1 latest HTML report per story in `test-output/`.
  - Command: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode deep -Verbose`

- **CLEAN-DRY**: Preview mode — list files to be deleted WITHOUT deleting. Use to verify before Safe/Deep.
  - Command: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode dry`

- **SKIP-CLEANUP**: Skip cleanup and end session immediately.

### Cleanup Targets

| Category | Target | Safe | Deep |
|---|---|---|---|
| Temp files | `*.tmp`, `*.temp`, `*.bak`, `*.swp`, `*.DS_Store` | ✓ | ✓ |
| Empty dirs | Empty folders (excl. `.git`, `.agents`, `src`) | ✓ | ✓ |
| Java artifacts | `target/` directory, `*.class` files | ✓ | ✓ |
| Brain temp media | `.tempmediaStorage` files > 3 days old | ✓ | ✓ |
| Browser scratchpad | `brain/*/browser/` files > 7 days old | ✓ | ✓ |
| Old test reports | `test-output/` older HTML reports (keep latest per story) | ✗ | ✓ |

> [!NOTE]
> **Cleanup script location:** `scripts/cleanup.ps1` in the workspace root.
> Run from workspace root: `.\scripts\cleanup.ps1 -Mode safe`
