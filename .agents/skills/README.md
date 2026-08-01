# Skills Management / Quản lý Skill (.agents/skills/)

This directory manages **Skills** (Automated Agent Execution Workflows & Capabilities) organized by development lifecycle phases for Antigravity AI Agents.
*(Thư mục này quản lý các Skill - Kỹ năng tự động hóa và Quy trình thực thi của Antigravity AI Agent theo các giai đoạn phát triển.)*

## Phase-based Directory Structure / Cấu trúc Thư mục theo Giai đoạn:

```text
.agents/skills/
├── phase_1_business_analysis/            # Phase 1: Phân tích Nghiệp vụ & Rà soát Yêu cầu
│   ├── 01_analyze_requirements/          # Skill S01: Phân tích User Story, AC & Rủi ro NFRs
│   └── 02_requirement_review/            # Skill S02: Rà soát Yêu cầu, Gap Analysis & Soạn câu hỏi BA
├── phase_2_planning_and_design/          # Phase 2: Lập Kế hoạch & Thiết kế Architecture
│   ├── 03_test_planning/                 # Skill S03: Lập Kế hoạch & Định hướng Chiến lược Kiểm thử
│   ├── 04_test_design_overview/          # Skill S04: Tổng quan Kiến trúc Thiết kế Kiểm thử
│   ├── 05_test_scenario/                 # Skill S05: Thiết kế Kịch bản Kiểm thử Cấp cao
│   ├── 06_test_case/                     # Skill S06: Định nghĩa Kịch bản Test Case BDD Chi tiết
│   └── 07_test_data/                     # Skill S07: Thiết kế & Tạo Dữ liệu Kiểm thử (JSON/CSV)
├── phase_3_execution_and_automation/     # Phase 3: Thực thi Code & Tự động hóa
│   └── README.md                         # Sinh code Screenplay (Java + Playwright), chạy test & Self-healing
├── phase_4_release_and_monitor/          # Phase 4: Phát hành & Giám sát Chất lượng
│   └── README.md                         # Tích hợp CI/CD GitHub Actions & Allure Reporting
└── qa_agent_workflow/                    # Master Human-in-the-Loop Workflow (5 Giai đoạn)
```
