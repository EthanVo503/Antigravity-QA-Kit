# QA FRAMEWORK PROJECT RULES
# (QUY TẮC KỸ THUẬT NỀN TẢNG CHO QA FRAMEWORK)

This document outlines the core technical rules for Test Design and Test Execution within the Antigravity-QA-Kit.

## 1. Exhaustive Test Case Generation (Thiết kế Test Case Chi tiết)
- **NO GROUPING**: Do not group multiple assertions, UI validations, or error logic into a single test case. Each validation point, error message, and boundary condition MUST be a separate, independent test case.
  *(Tuyệt đối không gộp chung các điều kiện kiểm thử. Mỗi một điểm kiểm tra giao diện, mỗi câu báo lỗi hay mỗi giá trị biên đều phải được tách thành 1 test case độc lập.)*
- **MANDATORY COVERAGE**: For every functional requirement or user story, the AI MUST generate at minimum:
  - 1 Happy Path case.
  - 2 Negative/Edge cases.
  - 1 Security or Performance case (where applicable, e.g., IDOR, spam click, rate limit).
  *(Đối với mỗi tính năng/yêu cầu, bắt buộc phải sinh ra ít nhất: 1 Happy Path, 2 Negative/Edge cases, và 1 Security/Performance case.)*
- **FAST-TRACK EXHAUSTION**: When running in Fast-Track mode, the AI must automatically select the most detailed options to produce the maximum number of reasonable test cases, maintaining structural isolation.
  *(Khi chạy Fast-Track, AI tự động áp dụng mức độ chi tiết cao nhất (Exhaustive Testing) để sinh ra số lượng test case lớn và tách biệt nhất có thể.)*

## 2. Test Case Structure (Cấu trúc Test Case)
- **BDD FORMAT**: All detailed test cases (Phase 2 - S06) must strictly follow Given-When-Then Gherkin syntax.
- **TRACEABILITY**: Every test case must maintain explicit traceability to at least one REQ, NFR, or GAP ID.

## 3. Data Independence (Độc lập Dữ liệu)
- **ISOLATED EXECUTION**: Test cases must not depend on the state left by previous test cases. Explicitly define mock data setup requirements for each scenario (S07).

## 4. UI/UX and State Handling
- **EDGE STATES**: Always include test cases for offline states, loading states, and network timeouts.
- **ASSET FALLBACKS**: Always test missing assets (e.g., broken images, missing fonts) and verify placeholder logic.

## 5. Security & Constraints
- **INPUT VALIDATION**: Boundary Value Analysis (BVA) must be applied to all inputs (max length, min length, special chars).
- **AUTHORIZATION**: Verify role-based access control (RBAC) and Direct Object Reference (IDOR) protections for any sensitive data.

## 6. HTML Export Compliance
- **COMPREHENSIVE EXPORT**: All HTML exports must be strictly bilingual (EN/VI) and include all relevant matrices (S01 to S07) in a tabbed or highly readable structure without data truncation.
