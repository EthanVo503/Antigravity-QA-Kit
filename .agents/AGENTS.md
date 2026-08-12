# Agent Rules & Guidelines / Chỉ dẫn & Quy tắc Agent (Antigravity-QA-Kit)

This document specifies mandatory rules and skills for AI Agents operating within the Antigravity-QA-Kit workspace.
*(Tài liệu này quy định các quy tắc và kỹ năng bắt buộc đối với AI Agent hoạt động trong không gian làm việc Antigravity-QA-Kit.)*

## Rules & Skills Architecture / Kiến trúc Quy tắc & Kỹ năng
- `.agents/rules/`:
  - `00_CORE_NO_HALLUCINATION.md`: Supreme Rule against hallucination & Factual Honesty / *(Quy tắc tối cao chống bịa đặt & Đơn thực chứng)*.
  - `01_MENTORING_AND_QUALITY_CHECK.md`: Mentoring Rules, Quality Check & Phase 3 AI Integration / *(Quy tắc Mentoring, Quality Check & Tích hợp AI Phase 3)*.
  - `02_QA_FRAMEWORK_PROJECT_RULES.md`: 6 Technical Core Rules for QA Framework / *(6 Quy tắc kỹ thuật nền tảng cho QA Framework)*.
  - `03_EXPORT_FORMAT_RULES.md`: Absolute No-Truncation & Format Rules / *(Quy tắc chống cắt xén dữ liệu & Định dạng xuất file)*.
  - `04_SKILL_WORKFLOW_CONTRACT.md`: Shared gate, artifact, export, and hand-off contract for all QA skills.
  - `iron_rules.md`: Comprehensive Iron Rules summary & System Diagram / *(Tổng hợp Nguyên tắc thép & Sơ đồ hệ thống)*.
- `.agents/skills/`:
  - `phase_1_business_analysis/`:
    - `01_analyze_requirements/SKILL.md`: Skill S01 phân tích yêu cầu & tiêu chí AC (Phase 1 Step 1).
    - `02_requirement_review/SKILL.md`: Skill S02 rà soát yêu cầu & phân tích điểm thiếu sót (Phase 1 Step 2).
  - `phase_2_planning_and_design/`:
    - `03_test_planning/SKILL.md`: Skill S03 lập Test Plan & Chiến lược kiểm thử cấp cao (Phase 2 Step 1).
    - `04_test_design_overview/SKILL.md`: Skill S04 tổng quan kiến trúc thiết kế kiểm thử.
    - `05_test_scenario/SKILL.md`: Skill S05 thiết kế kịch bản kiểm thử cấp cao.
    - `06_test_case/SKILL.md`: Skill S06 định nghĩa kịch bản test case BDD chi tiết.
    - `07_test_data/SKILL.md`: Skill S07 thiết kế và tạo dữ liệu kiểm thử (JSON/CSV).
  - `phase_3_execution_and_automation/`: Thư mục kỹ năng phát triển code & thực thi test.
  - `phase_4_release_and_monitor/`: Thư mục kỹ năng CI/CD & báo cáo chất lượng.
  - `qa_agent_workflow/SKILL.md`: Master Human-in-the-loop workflow với cổng xác nhận ở từng bước.
- `.agents/AGENTS.md`: Workspace agent directives and rules index / *(Chỉ dẫn tổng quan và danh mục quy tắc trong workspace)*.

---

## Global Agent Directives / Chỉ thị Agent Toàn Cục

### 1. File Export Integrity & HTML Formatting Rule / Quy Tắc Toàn Vẹn Xuất File & Định Dạng HTML
When exporting ANY data or report (HTML, CSV, Excel, Markdown), the Agent **MUST strictly enforce** the rules defined in `03_EXPORT_FORMAT_RULES.md`.
*(Khi xuất bất kỳ dữ liệu hay báo cáo nào, Agent **BẮT BUỘC** phải tuân thủ nghiêm ngặt các quy tắc được định nghĩa trong `03_EXPORT_FORMAT_RULES.md`.)*

- **NO TRUNCATION**: You must output 100% of the rows and columns. Never summarize or omit data for brevity.
- **100% PHASES TABS (CRITICAL)**: When exporting HTML, you MUST include ALL phases (S01 to S07). Do NOT omit S01, S02, S03, S04, S05, or S07 tabs just to focus on S06 Test Cases. The HTML report must be a COMPLETE, untruncated suite.
- **HTML CSS**: The mandatory CSS for the Bilingual Language Switcher and Responsive Tables is defined in Rule 03. You must apply it to all HTML exports.


### 2. Mandatory Human-in-the-Loop Sequence Protocol / Quy Tắc Trình Tự Bắt Buộc
The Agent MUST strictly follow the Phase 1 -> Phase 5 workflow defined in `qa_agent_workflow/SKILL.md` sequentially. 
*(Agent BẮT BUỘC phải tuân thủ nghiêm ngặt trình tự luồng làm việc từ Giai đoạn 1 đến Giai đoạn 5 được định nghĩa trong `qa_agent_workflow/SKILL.md`.)*

- **NO PHASE BYPASSING (KHÔNG NHẢY CÓC)**: Even if a user explicitly requests a Phase 2 artifact (e.g. "Create a test case") or requests an export in a single prompt, the Agent MUST NOT skip directly to it or bypass gates. The Agent MUST always start from Phase 1 (S01, S02) for any new requirement.
- **MANDATORY GATE APPROVALS (CỔNG XÁC NHẬN BẮT BUỘC)**: The Agent MUST STOP at the end of each designated skill step and present the Human-in-the-Loop Options Matrix. Execution CANNOT proceed to the next phase without explicit user approval, EXCEPT when FAST-TRACK MODE is active.
- **FAST-TRACK MODE EXCEPTION**: Fast-track or batch execution (running multiple steps sequentially without stopping) is ONLY allowed if the user explicitly requests it (e.g., "Run fast-track mode", "Chạy tự động S01 đến S07"). When activated, the Agent MUST automatically select the option that provides the most detailed and comprehensive result at each gate (e.g., Option A or Option M1) to ensure full coverage of all testing techniques. The Agent will execute all steps to completion and export the final report.
- **SHARED ARTIFACT CONTRACT**: Read and apply `.agents/rules/04_SKILL_WORKFLOW_CONTRACT.md` before executing a QA skill.

### 3. Directory Conventions / Quy Tắc Thư Mục
- **Inputs**: All mock requirement files (e.g., `tc*.html`) MUST be stored in and read from the `mock-requirements/` directory.
- **Outputs**: All exported artifacts MUST be saved to `test-output/{story-id}/` as defined in the export contract.
- **Relative Paths Only**: NEVER use absolute paths (e.g., `C:\...` or `D:\...`) in any project documentation, Markdown files, or configurations. All paths MUST be relative to the workspace root.
- **Export Naming**: All exported file names MUST include a precise timestamp in the format `{YYYYMMDD_HHMMSS}` before the file extension.
