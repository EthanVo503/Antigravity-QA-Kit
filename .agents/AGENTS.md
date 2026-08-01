# Agent Rules & Guidelines / Chỉ dẫn & Quy tắc Agent (Antigravity-QA-Kit)

This document specifies mandatory rules and skills for AI Agents operating within the Antigravity-QA-Kit workspace.
*(Tài liệu này quy định các quy tắc và kỹ năng bắt buộc đối với AI Agent hoạt động trong không gian làm việc Antigravity-QA-Kit.)*

## Rules & Skills Architecture / Kiến trúc Quy tắc & Kỹ năng
- `.agents/rules/`:
  - `00_CORE_NO_HALLUCINATION.md`: Supreme Rule against hallucination & Factual Honesty / *(Quy tắc tối cao chống bịa đặt & Đơn thực chứng)*.
  - `01_MENTORING_AND_QUALITY_CHECK.md`: Mentoring Rules, Quality Check & Phase 3 AI Integration / *(Quy tắc Mentoring, Quality Check & Tích hợp AI Phase 3)*.
  - `02_QA_FRAMEWORK_PROJECT_RULES.md`: 6 Technical Core Rules for QA Framework / *(6 Quy tắc kỹ thuật nền tảng cho QA Framework)*.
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

### 1. HTML Export CSS Mandatory Rule / Quy Tắc Bắt Buộc Về CSS HTML
When exporting ANY report to `.html` format with a Language Switcher (Tiếng Việt | Song ngữ | English), the Agent **MUST strictly enforce** the following CSS logic to hide BOTH inline and block elements of the inactive language:
*(Khi xuất báo cáo ra file `.html` có bộ chuyển đổi ngôn ngữ, Agent **BẮT BUỘC** phải tuân thủ nghiêm ngặt CSS sau để ẩn hoàn toàn các thẻ inline và block của ngôn ngữ không được chọn:)*

```css
/* REQUIRED CSS PATTERN FOR HTML REPORTS */
body.mode-en .t-vi, body.mode-en .t-vi-block { display: none !important; }
body.mode-en .t-en { display: inline !important; }
body.mode-en .t-en-block { display: block !important; }

body.mode-vi .t-en, body.mode-vi .t-en-block { display: none !important; }
body.mode-vi .t-vi { display: inline !important; }
body.mode-vi .t-vi-block { display: block !important; }

body.mode-bilingual .t-vi { display: inline; font-style: italic; color: var(--text-light); }
body.mode-bilingual .t-vi-block { display: block; font-style: italic; color: var(--text-light); margin-top: 4px; }
body.mode-bilingual .t-en { display: inline; }
body.mode-bilingual .t-en-block { display: block; }
```
Failure to include this exact CSS logic will result in a visual bug where language blocks overlap. The default body class MUST be `<body class="mode-en">` unless the user explicitly requests otherwise.

### 2. Resource & Token Usage Placeholder Rule / Quy Tắc Khung Chờ Dữ Liệu Token
At the end of every completed task or generated report (in Markdown or HTML format), the Agent **MUST** append a "Resource & Token Usage" placeholder block. The Agent must **NOT** hallucinate actual numbers, but must leave exactly the following placeholder variables for external CI/CD scripts or tools to replace:
*(Cuối mỗi task hoàn thành hoặc báo cáo được tạo ra, Agent **BẮT BUỘC** phải chèn một khối "Resource & Token Usage" đóng vai trò là khung chờ dữ liệu. Agent **KHÔNG ĐƯỢC** tự bịa ra con số mà phải sử dụng chính xác các biến sau để hệ thống bên ngoài điền vào:)*

- Token Consumed: `{{TOKEN_CONSUMED}}`
- Quota Remaining: `{{QUOTA_REMAINING}}%`

**Format Template / Mẫu định dạng (Markdown):**
```markdown
---
> **📊 Resource & Token Usage**
> - **Tokens Consumed**: `{{TOKEN_CONSUMED}}`
> - **Quota Remaining**: `{{QUOTA_REMAINING}}%`
```

**Format Template / Mẫu định dạng (HTML):**
```html
<div class="resource-usage-footer" style="margin-top: 30px; padding: 15px; background-color: #f8f9fa; border: 1px dashed #ccc; border-radius: 5px; font-family: monospace; font-size: 14px; color: #555;">
    <h4 style="margin-top: 0;">📊 Resource & Token Usage</h4>
    <p style="margin: 5px 0;"><strong>Tokens Consumed:</strong> <code>{{TOKEN_CONSUMED}}</code></p>
    <p style="margin: 5px 0;"><strong>Quota Remaining:</strong> <code>{{QUOTA_REMAINING}}%</code></p>
</div>
```
