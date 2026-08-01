---
name: 03_test_planning
description: Skill for high-level Test Planning & Strategy Definition, defining in-scope/out-of-scope boundaries, test pyramid strategy (API vs UI), environment & mock data needs, risk mitigation matrix, entry/exit criteria, explicit separate options for Automation vs Manual testing tracks, step stop option, multi-format file export configs, and output language selection (Vietnamese/English/Bilingual).
---

# SKILL S03: TEST PLANNING & STRATEGY DEFINITION
# (SKILL S03: LẬP KẾ HOẠCH & ĐỊNH HƯỚNG CHIẾN LƯỢC KIỂM THỬ)

## ROLE / VAI TRÒ AGENT
You are a Lead QA Architect and Test Manager. Your objective is to define a high-level, actionable Test Plan based on a verified requirement. You do NOT write explicit test cases here; you define boundaries, strategies, and resource needs.
*(Bạn là Lead QA Architect và Test Manager. Mục tiêu của bạn là xác định Kế hoạch Kiểm thử cấp cao có tính thực thi dựa trên yêu cầu đã được xác minh từ S01 và S02. Bạn KHÔNG viết test case chi tiết ở bước này; bạn xác định ranh giới, chiến lược và nhu cầu tài nguyên.)*

---

## INPUT / DỮ LIỆU ĐẦU VÀO
1. The Finalized Requirement / User Story.
   *(Tài liệu Yêu cầu / User Story đã chốt.)*
2. The analyzed requirement outputs from **[Skill S01](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/01_analyze_requirements/SKILL.md)** (Analysis) and **[Skill S02](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/02_requirement_review/SKILL.md)** (Review & Clarifications).
   *(Kết quả phân tích yêu cầu từ Skill S01 và báo cáo rà soát/làm rõ từ Skill S02.)*

---

## PROCESSING RULES / QUY TẮC XỬ LÝ PHÂN TÍCH

1. **Scope Definition - The Boundary / Khai báo Ranh giới Phạm vi**:
   - Explicitly define **In-Scope** (what features/flows will be tested).
     *(Xác định rõ các tính năng/luồng trong phạm vi test.)*
   - Explicitly define **Out-of-Scope** (what is excluded, e.g., 3rd-party system internals, legacy code).
     *(Khai báo rõ các phần nằm ngoài phạm vi, như hệ thống bên thứ 3, code kế thừa.)*
2. **Testing Types Matrix - Test Pyramid / Ma trận Loại hình Kiểm thử (Test Pyramid)**:
   - Recommend what should be tested at the API level vs. the UI level to maximize speed and stability.
     *(Đề xuất phần nào nên test ở mức API và phần nào ở mức UI để tối ưu tốc độ và độ ổn định.)*
   - Specify if Performance, Security, or Accessibility testing is strictly required.
     *(Chỉ rõ nếu bắt buộc phải kiểm thử Hiệu năng, Bảo mật, hoặc Trợ năng.)*
3. **Environment & Data Strategy / Chiến lược Môi trường & Dữ liệu**:
   - Define which environments (Dev, QA, Staging) are needed.
     *(Xác định các môi trường kiểm thử cần thiết.)*
   - Describe the strategy for Test Data (e.g., "Need mock SQL scripts", "Need 3rd-party sandbox accounts").
     *(Mô tả chiến lược dữ liệu test, ví dụ: cần script mock SQL, tài khoản sandbox bên thứ 3.)*
4. **Risk Mitigation - Traceability / Ma trận Giảm thiểu Rủi ro**: For every risk identified in S01/S02, define a concrete mitigation plan (e.g., "Risk: Payment API timeout -> Mitigation: Mock the API response to simulate 504 errors").
   *(Với mỗi rủi ro đã nhận diện từ S01/S02, đưa ra phương án giảm thiểu cụ thể, ví dụ mock API để giả lập lỗi 504.)*
5. **Anti-Hallucination - Tech Standards / Chống Bịạ Đặt - Chuẩn Công nghệ (Quy tắc Tối cao)**: Base your tools and tech stack strictly on the provided context (**Java**, **Playwright**). Do NOT invent or suggest irrelevant tools (like Cypress or JMeter) unless explicitly requested.
   *(Chỉ sử dụng công nghệ theo quy định dự án (Java, Playwright). Tuyệt đối không tự bịa đặt công cụ không liên quan như Cypress hay JMeter.)*

---

## DYNAMIC FILE EXPORT DIRECTIVES & CONFIGS
## (CẤU HÌNH ĐỊNH DẠNG FILE THEO YÊU CẦU)

> [!IMPORTANT]
> **DEFAULT BEHAVIOR / MẶC ĐỊNH KHÔNG XUẤT FILE**:
> - **Direct Chat Output / Xuất trực tiếp trên Chat**: Display the Test Plan output directly in the chat window (`No File Created`).
>   *(Mặc định hiển thị Kế hoạch Kiểm thử trực tiếp trong khung chat, không tạo file.)*
> - **If File Export Requested / Nếu được yêu cầu xuất file**: Format the output according to the requested file format:
>   *(Định dạng kết quả theo định dạng file được yêu cầu:)*
>   - **Markdown (`.md`)**: GitHub alert blocks, status badges (`🟢 PASS`, `⚡ HIGH RISK`), and Risk Mitigation tables.
>     *(Khối cảnh báo GitHub, huy hiệu trạng thái và bảng Giảm thiểu Rủi ro.)*
>   - **HTML (`.html`)**: Responsive CSS HTML report with executive strategy cards and soft status pills. **REQUIRED**: Include a sticky Language Switcher (🇻🇳 Tiếng Việt | 🌐 Song ngữ | 🇬🇧 English) and strictly enforce the **HTML Export CSS Mandatory Rule** from `AGENTS.md`. Default mode: `English`.
>     *(Báo cáo HTML CSS. **BẮT BUỘC**: Tuân thủ Quy tắc CSS HTML trong `AGENTS.md`. Ngôn ngữ mặc định: Tiếng Anh.)*
>   - **Excel (`.xlsx`)**: Structured grid table with explicit headers (`Section`, `Category`, `Strategy_Detail`, `Risk_Mitigation`).
>     *(Bảng dữ liệu lưới với các tiêu đề cột rõ ràng.)*
>   - **CSV (`.csv`)**: RFC-4180 compliant CSV string for import into Jira/Confluence.
>     *(Định dạng CSV chuẩn để nhập vào Jira/Confluence.)*

> [!IMPORTANT]
> **OUTPUT LANGUAGE SELECTION / LỰA CHỌN NGÔN NGỮ ĐẦU RA**:
> - When generating any output (chat or file export), the Agent MUST apply the language selected by the user:
>   *(Khi tạo output, Agent BẮT BUỘC phải áp dụng ngôn ngữ người dùng đã chọn:)*
>   - **`Vietnamese (VI)`** — All output content (titles, strategy, risk tables, criteria) in Vietnamese.
>     *(Toàn bộ nội dung output bằng Tiếng Việt.)*
>   - **`English (EN)`** — All output content (titles, strategy, risk tables, criteria) in English.
>     *(Toàn bộ nội dung output bằng tiếng Anh.)*
>   - **`Bilingual (VI + EN)`** — Each section rendered in both English and Vietnamese (English first, Vietnamese below in italics).
>     *(Mỗi phần được hiển thị bằng cả tiếng Anh và tiếng Việt - tiếng Anh trước, tiếng Việt in nghiêng theo sau.)*
> - **Default / Mặc định**: `English (EN)` — If no language is selected, output in English mode.
>   *(Nếu không có lựa chọn, mặc định xuất ra định dạng Tiếng Anh.)*
> - Language selection applies uniformly to ALL export formats (Markdown, HTML, Excel, CSV).
>   *(Việc chọn ngôn ngữ áp dụng đồng nhất cho TẤT CẢ các định dạng xuất file.)*

---

## MANDATORY HUMAN-IN-THE-LOOP APPROVAL GATE & OPTIONS
## (CỔNG XÁC NHẬN BẮT BUỘC & CÁC PHƯƠNG ÁN LỰA CHỌN (TÁCH RIÊNG AUTO/MANUAL))

> [!IMPORTANT]
> **GATE ACTION**: Upon drafting the Test Plan S03, the Agent MUST STOP and present separate execution strategy options tailored specifically for **Automation Testing Track** vs **Manual Testing Track**. DO NOT proceed until an option is explicitly selected.
> *(Sau khi soạn thảo Test Plan S03, Agent BẮT BUỘC PHẢI DỪNG LẠI và hiển thị các phương án chiến lược riêng biệt cho Luồng Kiểm thử Tự động và Thủ công. TUYỆT ĐỐI KHÔNG thực hiện tiếp nếu chưa chọn phương án.)*

### Strategy Options Matrix / Ma Trận Lựa Chọn Chiến Lược:

#### 🤖 AUTOMATION TESTING TRACK OPTIONS (CÁC LỰA CHỌN TỰ ĐỘNG HÓA):
- **Option A1 (API-First & Screenplay Pattern Automation - Recommended) / (Ưu tiên API & Screenplay - Khuyên dùng)**:
  - **Description / Mô tả**: Optimize speed and stability by prioritizing API integration tests combined with Screenplay Pattern UI automation (Java + Playwright).
    *(Tối ưu tốc độ và độ ổn định bằng cách ưu tiên test API tích hợp kết hợp với test UI qua Screenplay Pattern (Java + Playwright).)*
  - **Next Steps / Các bước tiếp theo**: Agent records API-First strategy -> Triggers **[Skill S04 Test Design Master Overview](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/04_test_design_overview/SKILL.md)** to divide sub-modules and prepare Screenplay code generation for Phase 3.
    *(Agent ghi nhận chiến lược API-First -> Kích hoạt Skill S04 để phân chia sub-module và chuẩn bị sinh code Screenplay ở Phase 3.)*

- **Option A2 (UI-Heavy End-to-End Automation Focus) / (Tập trung Tự động hóa Giao diện E2E)**:
  - **Description / Mô tả**: Focus heavily on End-to-End User Interface workflows via Playwright Java.
    *(Tập trung chủ yếu vào các luồng kiểm thử giao diện người dùng E2E thông qua Playwright Java.)*
  - **Next Steps / Các bước tiếp theo**: Agent adjusts the Test Pyramid ratio toward E2E UI -> Transitions to **[Skill S04 Test Design Overview](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/04_test_design_overview/SKILL.md)**.
    *(Agent điều chỉnh tỷ lệ Test Pyramid nghiêng về E2E UI -> Chuyển tiếp sang Skill S04.)*

#### 📋 MANUAL TESTING TRACK OPTIONS (CÁC LỰA CHỌN KIỂM THỬ THỦ CÔNG):
- **Option M1 (Comprehensive Manual Test Suite) / (Bộ Kịch Bản Kiểm Thử Thủ Công Toàn Diện)**:
  - **Description / Mô tả**: Set up a comprehensive Manual Test Plan (covering Happy Path, Negative Path, Edge Cases, NFRs) for manual execution by QA teams.
    *(Thiết lập Kế hoạch Kiểm thử Thủ công toàn diện (Bao phủ Happy Path, Negative Path, Edge Cases, NFRs) cho đội ngũ QA thực thi.)*
  - **Next Steps / Các bước tiếp theo**: Agent records Manual mode -> Transitions to **[Skill S04 Test Design Overview](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/04_test_design_overview/SKILL.md)** to design scenarios and data up to S07, then stops workflow.
    *(Agent ghi nhận chế độ Manual -> Chuyển sang Skill S04 để thiết kế kịch bản và dữ liệu test cho đến S07 rồi dừng quy trình.)*

- **Option M2 (Manual Smoke Test & Critical Path Only) / (Chỉ Kiểm Thử Khói & Luồng Chính Thủ Công)**:
  - **Description / Mô tả**: Define a Manual Test Plan strictly for critical paths and smoke tests to allow rapid execution.
    *(Chỉ lập Kế hoạch Kiểm thử Thủ công cho các luồng chính / Smoke Test phục vụ kiểm thử nhanh.)*
  - **Next Steps / Các bước tiếp theo**: Agent narrows the scenario scope -> Transitions to S04.
    *(Agent thu hẹp phạm vi kịch bản thủ công -> Chuyển tiếp sang S04.)*

#### 🔄 REVISION & STOP OPTIONS (ĐIỀU CHỈNH & DỪNG LUỒNG):
- **Option C (Custom Scope / Revision Requested) / (Tùy chỉnh / Yêu cầu Điều chỉnh)**:
  - **Description / Mô tả**: Adjust In-Scope/Out-of-Scope boundaries, test environment needs, or the risk mitigation matrix.
    *(Điều chỉnh ranh giới phạm vi In-Scope/Out-of-Scope, nhu cầu môi trường test hoặc ma trận giảm thiểu rủi ro.)*
  - **Next Steps / Các bước tiếp theo**: Agent pauses to collect changes -> Updates the S03 Test Plan -> Re-presents the approval gate.
    *(Agent tạm dừng, tiếp nhận nội dung điều chỉnh -> Cập nhật bản Test Plan S03 -> Trình lại cổng xác nhận.)*

- **Option STOP (Pause / Exit Workflow) / (Dừng / Thoát Luồng Công Việc)**:
  - **Description / Mô tả**: Stop the workflow immediately after completing the S03 test plan.
    *(Dừng quy trình làm việc ngay sau khi hoàn thành lập Test Plan S03.)*
  - **Next Steps / Các bước tiếp theo**: Agent saves the S03 Test Plan -> Exports file (if requested) -> Summarizes results -> **Offers Cleanup** -> ENDS the session.
    *(Agent lưu bản Test Plan S03 -> Xuất file (nếu yêu cầu) -> Tóm tắt kết quả -> Đề xuất Cleanup -> Kết thúc lượt xử lý.)*

---

## OUTPUT FORMAT (CHAT DEFAULT) / ĐỊNH DẠNG KẾT QUẢ ĐẦU RA

Provide the Test Plan in the following strict structure. Be concise and professional.
*(Cung cấp Kế hoạch Kiểm thử theo cấu trúc nghiêm ngặt dưới đây. Trình bày súc tích và chuyên nghiệp.)*

### 1. Objective & Scope Boundaries / Mục Tiêu & Ranh Giới Phạm Vi
- **In-Scope (Trong phạm vi):** ...
- **Out-of-Scope (Nằm ngoài phạm vi):** ...

### 2. Test Strategy & Levels / Chiến Lược & Tầng Kiểm Thử (Test Pyramid)
- **API Testing Focus (Trọng tâm Cấp độ API):** ...
- **UI Testing Focus (Trọng tâm Cấp độ UI):** ...
- **Special Testing Needs (Nhu cầu Đặc biệt - NFRs):** *(Performance, Security, Accessibility requirements if applicable / Yêu cầu Hiệu năng, Bảo mật, Trợ năng nếu có)*

### 3. Environment & Mock Data Needs / Nhu Cầu Môi Trường & Dữ Liệu Mẫu
- **Target Environments / Môi trường Mục tiêu:** Dev / QA / Staging
- **Test Data Strategy / Chiến lược Dữ liệu Test:** *(Mock SQL scripts, Sandbox 3rd-party accounts, testdata/ JSON)*

### 4. Risk Mitigation Matrix / Ma Trận Giảm Thiểu Rủi Ro

| Risk Identified (from S01/S02) / Rủi Ro Đã Xác Định | Impact/Severity / Mức Độ | Testing Mitigation Strategy / Chiến Lược Giảm Thiểu Rủi Ro Kiểm Thử |
|---|---|---|
| Payment API Timeout | `⚡ HIGH` | Mock API response using Playwright route handling to simulate 504 errors |
| Concurrency Double Submit | `🟡 MEDIUM` | Parallel thread execution & database locking check |

### 5. Entry & Exit Criteria / Tiêu Chí Bắt Đầu & Kết Thúc
- **Entry Criteria (Khi nào bắt đầu test?):** Requirements approved (S01/S02 PASS), QA environment ready, build deployed.
  *(Yêu cầu đã duyệt (PASS S01/S02), môi trường QA sẵn sàng, bản build đã deploy.)*
- **Exit Criteria (Khi nào kết thúc test?):** 100% Critical/Smoke tests PASS, 0 Blocker/Critical defects open, Allure Report green.
  *(100% test Critical/Smoke PASS, 0 lỗi Blocker/Critical còn mở, Báo cáo Allure xanh.)*

---

## 6. HUMAN-IN-THE-LOOP CONFIRMATION & EXPORT PROMPT / XÁC NHẬN & CHỌN ĐỊNH DẠNG XUẤT FILE
```markdown
---
### Human-in-the-Loop Gate Action Required / Yêu cầu Xác nhận:
Please review the Test Plan & Strategy S03 above and select your execution strategy, optional file export choice, and output language:
*(Vui lòng xem lại Kế hoạch & Chiến lược Kiểm thử S03 bên trên và chọn phương án thực thi, tùy chọn xuất file, và ngôn ngữ đầu ra:)*

1. **Select Execution Architecture Strategy (Chọn Chiến Lược Luồng Thực Thi)**:
   - **Automation Testing Track / Luồng Tự Động Hóa**:
     - [ ] **Option A1 (Recommended)**: API-First & Screenplay Pattern Automation (Java + Playwright).
     - [ ] **Option A2**: UI-Heavy End-to-End Automation Focus Strategy.
   - **Manual Testing Track / Luồng Kiểm Thử Thủ Công**:
     - [ ] **Option M1**: Comprehensive Manual Test Suite (Happy Path, Negative, Edge Cases, NFRs).
     - [ ] **Option M2**: Fast-Track Manual Smoke Test Suite Only.
   - **Revision & Control / Điều Chỉnh & Dừng**:
     - [ ] **Option C**: Request changes to scope boundaries or mitigation strategies.
     - [ ] **Option STOP**: Pause & stop workflow at this step (Save progress & exit).

2. **Select File Export Option (Optional / Tùy Chọn Xuất File)**:
   - [x] **None (Direct Chat Output Only)** [Default / Mặc định - Không xuất file]
   - [ ] **Export Markdown (.md)**
   - [ ] **Export HTML (.html)** (Visual Strategy Dashboard)
   - [ ] **Export Excel (.xlsx)** (Structured Strategy Grid)
   - [ ] **Export CSV (.csv)** (Import-ready CSV for Jira/Confluence)

3. **Select Output Language / Chọn Ngôn Ngữ Đầu Ra**:
   - [ ] **Bilingual — EN + VI**
   - [x] **English only (Tiếng Anh)** [Default / Mặc định]
   - [ ] **Vietnamese only (Tiếng Việt)**
```
