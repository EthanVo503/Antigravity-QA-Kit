# Antigravity-QA-Kit

This repository contains a collection of Skills, Workflows, and Rules designed for QA/Test Engineers to build AI Agents on the Antigravity platform, enabling and enhancing software testing for both learning purposes and real-world projects.

## 🚀 Recent Updates & Features

The QA Kit has been heavily optimized and structured into a **Human-in-the-Loop QA Workflow**, ensuring full control over the QA artifact generation process from Requirement Analysis to Test Case Design.

### 1. Workflow Architecture (S01 - S07)
The Agent follows a strict sequence governed by the `qa_agent_workflow` skill. Execution cannot proceed to the next step without explicit user approval.
- **S01 — Requirements Analysis & Risk Assessment**: Extract business flows, implicit requirements, edge cases, and missing info.
- **S02 — Requirement Review & Gap Analysis**: Evaluate testability, identify gaps (GAP-01, GAP-02, etc.), and document assumptions.
- **S03 — Test Planning & Strategy**: Define scope, test pyramid (API vs UI), environment, and mitigation matrices.
- **S04 — Test Design Master Overview**: Break down features into modules and map them to testing techniques (Use Case, BVA, ECP, Decision Table).
- **S05 — Test Scenario Design**: Generate scenarios (Happy Path, Negative, Edge Cases, Security) with priority mappings and traceability.
- **S06 — Detailed BDD Test Cases**: Write concrete Gherkin Given-When-Then cases.
- **S07 — Test Data**: Design and structure the mock data (JSON/CSV) to support the test cases.

```mermaid
flowchart TD
    Req((Mock Requirements)) --> S01[S01: Analyze Requirements]
    
    subgraph Phase 1: Business Analysis
        S01 -->|Human Gate| S02[S02: Requirement Review]
    end
    
    subgraph Phase 2: Planning & Design
        S02 -->|Human Gate| S03[S03: Test Planning]
        S03 -->|Human Gate| S04[S04: Test Design Overview]
        S04 -->|Human Gate| S05[S05: Test Scenario Design]
        S05 -->|Human Gate| S06[S06: BDD Test Cases]
        S06 -.->|Option: Yes| S07[S07: Test Data Design]
    end
    
    S06 -->|Option: No / Stop| Export((Export Artifacts<br/>HTML/CSV/Markdown))
    S07 -->|Human Gate| Export
```


### 2. Standardized Export System (`test-output/`)
- All generated artifacts and test suites are now automatically exported to the `test-output/{story-id}/` directory (e.g., `test-output/PROD-001/`, `test-output/PROD-002/`).
- **Naming Convention**: `{story-id}_{skill-range}_{type}.{ext}` (e.g., `PROD-001_S01-S07_manual-suite.html`).
- **Bilingual HTML Exports**: The default export format is a highly polished, dark-mode HTML file featuring a Language Switcher (English 🇬🇧 & Vietnamese 🇻🇳) configured via `03_EXPORT_FORMAT_RULES.md`.
- **Absolute No-Truncation**: 100% of rows, columns, and data are exported. The AI is strictly forbidden from summarizing data for brevity during exports.

### 3. Agent Rules & Contracts (`.agents/rules/`)
The workspace enforces global directives to maintain quality and prevent hallucination:
- `00_CORE_NO_HALLUCINATION.md`: Supreme Rule against hallucination & Factual Honesty.
- `03_EXPORT_FORMAT_RULES.md`: Absolute No-Truncation & Format Rules (HTML CSS specs).
- `04_SKILL_WORKFLOW_CONTRACT.md`: Shared gate, artifact, export, and hand-off contract for all QA skills.
- `iron_rules.md`: Comprehensive Iron Rules summary & System Diagram.

## 📁 Repository Structure
- `.agents/rules/`: Contains global and QA-specific constraints.
- `.agents/skills/`: Divided into phases (Business Analysis, Planning & Design).
- `mock-requirements/`: Directory containing mock HTML requirement files (e.g., `tc01.html`, `tc02.html`) used to simulate Jira User Stories.
- `test-output/`: Destination directory for all exported Test Suites and Test Data.

## 🛠️ Usage
Trigger the master workflow by using the command:
```text
/qa_agent_workflow analyze the requirement at @[path/to/requirement.html]
```
Follow the interactive prompts (Human-in-the-Loop matrix) to navigate from S01 to S07. Export results to HTML when complete!
