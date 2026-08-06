# Skill Workflow Contract

This contract applies to every QA skill in `.agents/skills/`.

## Execution boundary

- Execute exactly one skill per user-approved gate. Never batch S01--S07.
- The implemented workflow ends after S07. The Automation-ready track produces approved specifications, traceability, and test data for a later Phase 3 implementation request; it does not claim to generate code, CI/CD, or self-healing until executable Phase 3--5 skills are added.
- Treat missing or unverified information as a question, assumption, or `UNTESTABLE` item. Never convert it into a product fact.

## Session artifact contract

Keep these structured artifacts in the active conversation/session. Do not create files unless the user requests an export.

| Artifact | Owner | Required identity |
|---|---|---|
| Requirement register | S01 | `REQ-*` or `NFR-*`, source, statement, status (`confirmed`, `assumption`, `open`, `untestable`) |
| Review register | S02 | `GAP-*`, linked requirement IDs, question, impact, resolution status |
| Test plan | S03 | plan version and linked requirement/risk IDs |
| Design map | S04 | module ID, linked requirement IDs, technique, rationale |
| Scenario register | S05 | `TS-*`, linked requirement IDs, priority, coverage status |
| Test-case register | S06 | `TC-*`, linked scenario IDs, data references |
| Test-data register | S07 | data-set ID, linked test-case IDs, schema, sensitivity classification |

At each gate, summarize the artifact IDs created or changed and ask the user whether to continue, revise, stop, or export. If a required prior artifact is absent, request it instead of inventing it.

## Export contract

- Default output is chat only; “save” means retaining the structured artifact in the active session.
- CSV is RFC 4180. XLSX is a genuine workbook, not a CSV file renamed to `.xlsx`.
- An HTML export always contains both Vietnamese and English text plus the prescribed language switcher. The selected language only sets its initial view.
- Use project-relative paths in instructions; do not embed machine-specific `file:///` paths.

## Template safety

Examples are illustrative only. Replace every sample feature, value, endpoint, selector, and expected result with input-backed content, or omit it.
