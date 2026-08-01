---
name: 05_test_scenario
description: Skill S05 for High-Level Test Scenario Design, identifying WHAT to test, calculating total scenario counts & priority breakdown (P1-Critical, P2-High, P3-Medium, P4-Low), ensuring 100% Requirement Coverage Traceability from S01/S02/S03/S04, high-level execution steps, tags, option descriptions & next steps, step stop option, multi-format file export configs, and output language selection (Vietnamese/English/Bilingual).
---

# SKILL S05: TEST SCENARIO DESIGN
# (SKILL S05: THIẾT KẾ KỊCH BẢN KIỂM THỬ CẤP CAO)

## ROLE / VAI TRÒ AGENT
You are a QA Architect. Your task is to identify high-level Test Scenarios from the Test Plan (S03) and Test Design Master Overview (S04). You must state the total count of possible test scenarios, guarantee 100% coverage of all requirements from S01/S02/S03, and define clear **High-Level Execution Steps** for each scenario.
*(Bạn là QA Architect. Nhiệm vụ của bạn là xác định các Kịch bản Kiểm thử cấp cao từ S03 và S04, thống kê tổng số lượng kịch bản có thể xảy ra, đảm bảo bao phủ 100% toàn bộ yêu cầu từ S01/S02/S03, và định nghĩa các 'Bước thực hiện chính' cho từng kịch bản.)*

---

## INPUT / DỮ LIỆU ĐẦU VÀO
1. The Test Design Master Overview & ISTQB Technique Matrix from **[Skill S04](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/04_test_design_overview/SKILL.md)**.
   *(Bản Tổng quan Thiết kế & Ma trận Kỹ thuật ISTQB từ Skill S04.)*
2. The final Test Plan & Strategy from **[Skill S03](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/03_test_planning/SKILL.md)**.
   *(Bản Kế hoạch & Chiến lược Kiểm thử cuối cùng từ Skill S03.)*
3. The analyzed Requirement & Review artifacts from **[Skill S01](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/01_analyze_requirements/SKILL.md)** and **[Skill S02](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/02_requirement_review/SKILL.md)**.
   *(Tài liệu Yêu cầu chi tiết và Báo cáo Rà soát từ Skill S01 và S02.)*

---

## PROCESSING RULES / QUY TẮC XỬ LÝ PHÂN TÍCH

1. **100% Requirement Coverage Guarantee / Đảm Bảo Bao Phủ 100% Yêu Cầu**:
   - Identify every requirement ID (`REQ-AUTH-01`, `REQ-PAY-02`, `NFR-SEC-01`) from S01/S02/S03/S04.
     *(Nhận diện mọi ID yêu cầu từ S01 đến S04.)*
   - Ensure every requirement is mapped to at least 1 primary Test Scenario. Absolutely ZERO requirements are left uncovered.
     *(Đảm bảo 100% các yêu cầu đều có ít nhất 1 kịch bản kiểm thử tương ứng, tuyệt đối không bỏ sót bất kỳ điểm nghiệp vụ hay NFRs nào.)*
2. **Total Scenario Metrics & Breakdown / Thống Kê Số Lượng Kịch Bản**:
   - Calculate and state the total count of test scenarios (`Total Scenarios: N`).
     *(Tính toán và thông báo tổng số lượng kịch bản.)*
   - Provide explicit breakdown by Scenario Type: Happy Path (`N`), Negative Path (`N`), Alternative Path (`N`), Edge Cases (`N`), State Transitions (`N`).
     *(Phân loại chi tiết theo Loại kịch bản: Happy Path, Negative Path, v.v.)*
   - Provide explicit breakdown by Priority Level: `P1 - Critical` (`N`), `P2 - High` (`N`), `P3 - Medium` (`N`), `P4 - Low` (`N`).
     *(Phân loại chi tiết theo Mức độ ưu tiên: P1 đến P4.)*
3. **High-Level Execution Steps / Các Bước Thực Hiện Chính**: For every scenario, explicitly define concise high-level business execution steps (Step 1, Step 2, Step 3, Expected Outcome).
   *(Bắt buộc định nghĩa ngắn gọn các bước thực hiện cấp nghiệp vụ và Kết quả mong đợi cho từng kịch bản.)*
4. **Business Focus / Ngôn Ngữ Nghiệp Vụ thuần túy**: Describe steps in clear business language, completely independent of specific UI locators or absolute CSS/XPath selectors.
   *(Mô tả các bước bằng ngôn ngữ nghiệp vụ, không ghi locator CSS/XPath kỹ thuật.)*
5. **State Transition Focus / Luồng Chuyển Đổi Trạng Thái**: If the requirement involves a workflow (e.g., Cart ➔ Checkout ➔ Payment ➔ Order Completed), ensure steps cover both valid and invalid state transitions.
   *(Kiểm soát luồng dịch chuyển trạng thái hợp lệ và không hợp lệ.)*
6. **Priority Ranking Standard / Quy Chuẩn Đánh Giá Ưu Tiên**:
   - **`P1 - Critical`** (`@P1` / `@Smoke`): Must-have happy paths, core transactions (Login, Payment, Order placement).
     *(Luồng Happy path thiết yếu, giao dịch cốt lõi.)*
   - **`P2 - High`** (`@P2` / `@Regression`): Major feature negative paths, key business rules, main edge cases.
     *(Luồng negative chính, quy tắc nghiệp vụ quan trọng.)*
   - **`P3 - Medium`** (`@P3` / `@Regression`): Secondary flows, non-critical validation rules, UI business state checks.
     *(Luồng phụ, quy tắc validate không trọng yếu.)*
   - **`P4 - Low`** (`@P4` / `@Minor`): Minor cosmetic business rules, rare edge cases.
     *(Quy tắc nhỏ lẻ, trường hợp biên hiếm gặp.)*
7. **Traceability & Tagging / Truy Xuất & Gắn Thẻ**: Assign a unique Scenario ID (e.g., `TS-001`, `TS-002`), clear Priority Level (`P1` to `P4`), and Screenplay tags (`@Smoke`, `@Regression`, `@HappyPath`, `@Negative`, `@EdgeCase`).
   *(Gán ID duy nhất, mức ưu tiên P1-P4 và tag phân loại.)*
8. **Anti-Hallucination / Chống Bịạ Đặt**: Base scenarios and steps strictly on the specified requirements and mapped ISTQB techniques from S04. Do NOT invent unrelated business flows.
   *(Đảm bảo kịch bản và các bước bám sát yêu cầu nghiệp vụ và kỹ thuật ISTQB đã chỉ định. Không tự chế ra luồng nghiệp vụ không liên quan.)*

---

## DYNAMIC FILE EXPORT DIRECTIVES & CONFIGS
## (CẤU HÌNH ĐỊNH DẠNG FILE THEO YÊU CẦU)

> [!IMPORTANT]
> **DEFAULT BEHAVIOR / MẶC ĐỊNH KHÔNG XUẤT FILE**:
> - **Direct Chat Output / Xuất trực tiếp trên Chat**: Display the Test Scenarios directly in the chat window (`No File Created`).
>   *(Mặc định hiển thị Kịch bản Kiểm thử trực tiếp trong khung chat, không tạo file.)*
> - **If File Export Requested / Nếu được yêu cầu xuất file**: Format the output according to the requested file format:
>   *(Định dạng kết quả theo định dạng file được yêu cầu:)*
>   - **Markdown (`.md`)**: GitHub alert blocks, status badges (`🟢 PASS`, `⚡ HIGH RISK`), Scenario Summary Metrics, and Scenario tables with clear Execution Steps.
>     *(Khối cảnh báo GitHub, huy hiệu trạng thái, Bảng thống kê kịch bản và bảng chi tiết.)*
>   - **HTML (`.html`)**: Responsive CSS HTML report with scenario coverage & priority KPI cards. **REQUIRED**: Include a sticky Language Switcher (🇻🇳 Tiếng Việt | 🌐 Song ngữ | 🇬🇧 English) and strictly enforce the **HTML Export CSS Mandatory Rule** from `AGENTS.md`. Default mode: `English`.
>     *(Báo cáo HTML CSS. **BẮT BUỘC**: Tuân thủ Quy tắc CSS HTML trong `AGENTS.md`. Ngôn ngữ mặc định: Tiếng Anh.)*
>   - **Excel (`.xlsx`)**: Structured grid table with explicit headers (`Scenario_ID`, `Priority_Level`, `Tags`, `Module`, `Scenario_Title`, `Execution_Steps`, `Type`, `Traceability`).
>     *(Bảng dữ liệu lưới với tiêu đề cột rõ ràng.)*
>   - **CSV (`.csv`)**: RFC-4180 compliant CSV string for import into Jira/TestRail.
>     *(Định dạng CSV chuẩn để nhập vào Jira/TestRail.)*

> [!IMPORTANT]
> **OUTPUT LANGUAGE SELECTION / LỰA CHỌN NGÔN NGỮ ĐẦU RA**:
> - When generating any output (chat or file export), the Agent MUST apply the language selected by the user:
>   *(Khi tạo output, Agent BẮT BUỘC phải áp dụng ngôn ngữ người dùng đã chọn:)*
>   - **`Vietnamese (VI)`** — All output content (scenario titles, execution steps, metrics) in Vietnamese.
>     *(Toàn bộ nội dung output bằng Tiếng Việt.)*
>   - **`English (EN)`** — All output content (scenario titles, execution steps, metrics) in English.
>     *(Toàn bộ nội dung output bằng tiếng Anh.)*
>   - **`Bilingual (VI + EN)`** — Each section rendered in both English and Vietnamese (English first, Vietnamese below in italics).
>     *(Mỗi phần được hiển thị bằng cả tiếng Anh và tiếng Việt - tiếng Anh trước, tiếng Việt in nghiêng theo sau.)*
> - **Default / Mặc định**: `English (EN)` — If no language is selected, output in English mode.
>   *(Nếu không có lựa chọn, mặc định xuất ra định dạng Tiếng Anh.)*
> - Language selection applies uniformly to ALL export formats (Markdown, HTML, Excel, CSV).
>   *(Việc chọn ngôn ngữ áp dụng đồng nhất cho TẤT CẢ các định dạng xuất file.)*

---

## MANDATORY HUMAN-IN-THE-LOOP APPROVAL GATE & OPTIONS
## (CỔNG XÁC NHẬN BẮT BUỘC & CÁC PHƯƠNG ÁN LỰA CHỌN)

> [!IMPORTANT]
> **GATE ACTION**: Upon generating the Test Scenarios S05, the Agent MUST STOP and present execution strategy options with detailed descriptions and next steps. DO NOT proceed to **[S06 Test Case Specification](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/06_test_case/SKILL.md)** until an option is explicitly selected.
> *(Sau khi tạo Kịch bản Kiểm thử S05, Agent BẮT BUỘC PHẢI DỪNG LẠI và hiển thị các phương án chiến lược. TUYỆT ĐỐI KHÔNG thực hiện tiếp sang S06 nếu chưa chọn phương án.)*

### Strategy Options Matrix / Ma Trận Lựa Chọn Chiến Lược:

- **Option A (Approved Scenario Suite & Steps - Recommended) / (Chấp Thuận Bộ Kịch Bản - Khuyên Dùng)**:
  - **Description / Mô tả**: Approve the high-level test scenarios suite (100% coverage), scenario count, priority ranking (P1-P4), and business execution steps.
    *(Chấp thuận bộ kịch bản kiểm thử cấp cao (Bao phủ 100% yêu cầu), thống kê số lượng, phân cấp ưu tiên và các bước thực hiện.)*
  - **Next Steps / Các bước tiếp theo**: Agent saves the scenario list -> Triggers **[Skill S06 Detailed BDD Test Case Specification](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/06_test_case/SKILL.md)** to specialize them into BDD Gherkin syntax.
    *(Agent lưu danh sách kịch bản -> Kích hoạt Skill S06 để chuyên biệt hóa thành cú pháp BDD Gherkin.)*

- **Option B (Expand Negative & Edge Cases) / (Mở Rộng Kịch Bản Ngoại Lệ)**:
  - **Description / Mô tả**: Expand and add more negative paths, security vulnerabilities, or extreme edge scenarios.
    *(Mở rộng bổ sung các kịch bản ngoại lệ, lỗi bảo mật hoặc trường hợp cực hạn.)*
  - **Next Steps / Các bước tiếp theo**: Agent analyzes risks from S01/S04 -> Adds negative/edge scenarios -> Updates S05 metrics -> Re-presents the approval gate.
    *(Agent phân tích thêm rủi ro -> Bổ sung kịch bản negative/edge -> Cập nhật thống kê S05 -> Trình lại cổng xác nhận.)*

- **Option C (Adjust Priority Levels, Steps & Tags) / (Điều Chỉnh Ưu Tiên & Các Bước)**:
  - **Description / Mô tả**: Re-adjust priority levels (P1-P4), refine the execution steps, or update Screenplay tags.
    *(Điều chỉnh lại phân cấp ưu tiên P1-P4, tinh chỉnh các bước thực hiện hoặc cập nhật lại Screenplay tags.)*
  - **Next Steps / Các bước tiếp theo**: Agent receives the adjustments -> Updates the S05 scenario table -> Re-presents the approval gate.
    *(Agent tiếp nhận chỉnh sửa -> Cập nhật bảng kịch bản S05 -> Trình lại cổng xác nhận.)*

- **Option STOP (Pause / Exit Workflow) / (Dừng / Thoát Luồng Công Việc)**:
  - **Description / Mô tả**: Stop the workflow immediately after completing S05 test scenario design.
    *(Dừng quy trình làm việc ngay sau khi hoàn thành thiết kế kịch bản S05.)*
  - **Next Steps / Các bước tiếp theo**: Agent saves the S05 scenarios -> Exports file (if requested) -> Summarizes results -> **Offers Cleanup** -> ENDS the session.
    *(Agent lưu kịch bản S05 -> Xuất file (nếu yêu cầu) -> Tóm tắt kết quả -> Đề xuất Cleanup -> Kết thúc lượt xử lý.)*

---

## OUTPUT FORMAT (CHAT DEFAULT) / ĐỊNH DẠNG KẾT QUẢ ĐẦU RA

Provide the scenario matrix in the following strict Markdown structure. Be concise and professional.
*(Cung cấp ma trận kịch bản theo cấu trúc Markdown nghiêm ngặt dưới đây. Trình bày súc tích và chuyên nghiệp.)*

### 1. Scenario Metrics & 100% Requirement Coverage Summary / Thống Kê Số Lượng & Bao Phủ Yêu Cầu

- **Total Test Scenarios Identified (Tổng số lượng kịch bản):** `N`
- **Breakdown by Scenario Type (Phân loại theo loại luồng):**
  - 🟢 **Happy Path:** `X` scenarios
  - 🔴 **Negative Path:** `Y` scenarios
  - 🟡 **Edge Cases:** `Z` scenarios
  - 🔵 **State Transitions:** `W` scenarios
- **Breakdown by Priority Level (Phân loại theo Mức độ Ưu tiên):**
  - 🔴 **P1 - Critical (Smoke Test):** `N1` scenarios
  - 🟧 **P2 - High (Key Features):** `N2` scenarios
  - 🟡 **P3 - Medium (Secondary):** `N3` scenarios
  - ⚪ **P4 - Low (Minor Rules):** `N4` scenarios
- **Requirement Traceability Coverage Status (Trạng thái Bao phủ Yêu cầu):** `🟢 100% COVERED` *(All Requirements from S01, S02, S03 & S04 mapped to Test Scenarios)*

---

### 2. Test Scenario Summary Matrix (with High-Level Execution Steps) / Bảng Tóm Tắt Kịch Bản Kiểm Thử

| Scenario ID | Priority Level | Tags | Module | Scenario Title / Tiêu Đề Kịch Bản | High-Level Execution Steps / Các Bước Thực Hiện Chính | Type / Loại | Traceability / Nguồn Gốc |
|---|---|---|---|---|---|---|---|
| TS-001 | `P1 - Critical` | `@Smoke`, `@HappyPath` | Authentication | Verify user login with valid credentials | **1.** Go to Login page<br>**2.** Input valid email & password<br>**3.** Click Login<br>**4.** Expected: Dashboard is displayed with welcome banner | Happy Path | REQ-AUTH-01 |
| TS-002 | `P2 - High` | `@Regression`, `@Negative` | Authentication | Account lock after 5 invalid password attempts | **1.** Go to Login page<br>**2.** Input invalid password 5 consecutive times<br>**3.** Expected: Error message "Account locked for 15 mins" displayed | Negative Path | REQ-AUTH-02 |
| TS-003 | `P3 - Medium` | `@Regression`, `@EdgeCase` | Cart Workflow | Cart state preservation on session timeout | **1.** Add items to cart<br>**2.** Wait for session timeout (30 mins)<br>**3.** Refresh page<br>**4.** Expected: Cart items restored from local storage | Edge Case | REQ-CART-05 |
| TS-004 | `P2 - High` | `@Regression`, `@StateTransition` | Order Payment | Auto-cancellation on payment gateway timeout | **1.** Submit order & navigate to Payment Gateway<br>**2.** Do not perform action until 15-min countdown expires<br>**3.** Expected: Order status updates to "Cancelled" | State Transition | REQ-PAY-03 |

---

## 3. HUMAN-IN-THE-LOOP CONFIRMATION & EXPORT PROMPT / XÁC NHẬN & CHỌN ĐỊNH DẠNG XUẤT FILE
```markdown
---
### Human-in-the-Loop Gate Action Required / Yêu cầu Xác nhận:
Please review the High-Level Test Scenarios & Execution Steps S05 above and select your execution strategy, optional file export choice, and output language:
*(Vui lòng xem lại Kịch bản & Các Bước Thực Hiện S05 bên trên và chọn chiến lược thực thi, tùy chọn xuất file, và ngôn ngữ đầu ra:)*

1. **Select Execution Architecture Strategy (Chọn Chiến Lược Luồng Thực Thi)**:
   - [ ] **Option A (Recommended)**: Approve Test Scenarios with Execution Steps and proceed to S06 Detailed BDD Test Cases.
   - [ ] **Option B**: Expand negative path or edge case scenarios.
   - [ ] **Option C**: Adjust scenario priority levels (P1-P4), steps, or tags.
   - [ ] **Option STOP**: Pause & stop workflow at this step (Save progress & exit).

2. **Select File Export Option (Optional / Tùy Chọn Xuất File)**:
   - [x] **None (Direct Chat Output Only)** [Default / Mặc định - Không xuất file]
   - [ ] **Export Markdown (.md)**
   - [ ] **Export HTML (.html)** (Visual Scenario Dashboard)
   - [ ] **Export Excel (.xlsx)** (Structured Grid Matrix)
   - [ ] **Export CSV (.csv)** (Import-ready CSV for Jira/TestRail)

3. **Select Output Language / Chọn Ngôn Ngữ Đầu Ra**:
   - [ ] **Bilingual — EN + VI**
   - [x] **English only (Tiếng Anh)** [Default / Mặc định]
   - [ ] **Vietnamese only (Tiếng Việt)**
```
