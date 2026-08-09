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

## Export & Language defaults

These rules apply uniformly to ALL skills. Skills must NOT duplicate them; link here instead.

### File export

- **Default**: Output to chat only. Do NOT create files unless the user explicitly requests an export.
- **Output directory**: All exported files MUST be saved to `test-output/{story-id}/` relative to the workspace root (e.g., `test-output/PROD-001/`). Create the directory if it does not exist. Never save exports directly to the workspace root or any other path.
- **Naming convention**: `{story-id}_{skill-range}_{type}.{ext}` — e.g., `PROD-001_S01-S07_manual-suite.html`, `PROD-001_S07_test-data.json`.
- **Supported formats**: Markdown (`.md`), HTML (`.html`), Excel (`.xlsx`), CSV (`.csv`), JSON (`.json` — S07 only).
- **HTML**: Must use the dark-mode CSS + bilingual Language Switcher defined in `03_EXPORT_FORMAT_RULES.md`. Initial view is set by the user's language choice; the file always contains both languages.
- **CSV**: RFC 4180. Values with commas/newlines must be double-quoted.
- **XLSX**: Genuine workbook — not a renamed CSV.
- **No truncation**: Export 100% rows and 100% columns. Never write `...` or "Same as above".

### Output language

| Code | Behavior |
|---|---|
| `EN` (default) | All output content in English only. |
| `VI` | All output content in Vietnamese only. |
| `Bilingual` | Both languages per section — English first, Vietnamese in italics below. |

Language selection applies to every format including JSON (except JSON payload keys, which stay in English for code compatibility).

## Gate block template

After completing each skill output, STOP and present this confirmation block. Fill in the skill-specific options; keep the export/language rows unchanged.

```
---
### ⏸ Human-in-the-Loop Gate — [Skill Name]
Review the output above, then choose:

**1. Action:**
- [ ] Option A — [description] → Next: [next skill or action]
- [ ] Option B — [description] → Next: [next skill or action]
- [ ] Option C — [description] → Next: [adjust / re-present gate]
- [ ] STOP — Save progress & exit workflow

**2. File export (optional):**
- [x] None (chat only) [default]
- [ ] Markdown (.md) | HTML (.html) | Excel (.xlsx) | CSV (.csv)

**3. Output language:**
- [x] English [default] | [ ] Vietnamese | [ ] Bilingual
```

## Template safety

Examples are illustrative only. Replace every sample feature, value, endpoint, selector, and expected result with input-backed content, or omit it.
