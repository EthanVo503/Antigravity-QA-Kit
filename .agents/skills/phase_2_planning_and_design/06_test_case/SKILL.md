---
name: 06_test_case
description: Skill S06 for Detailed BDD/Gherkin Test Case Specification & ISTQB Technique Application (BVA, ECP, Decision Table), semantic interaction mapping, concrete data examples, option descriptions & next steps, step stop option, multi-format file export configs, and output language selection (Vietnamese/English/Bilingual).
---

# SKILL S06: DETAILED BDD TEST CASE SPECIFICATION & TECHNIQUE APPLICATION
# (SKILL S06: ĐỊNH NGHĨA KỊCH BẢN TEST CASE BDD CHI TIẾT & ÁP DỤNG KỸ THUẬT)

## ROLE / VAI TRÒ AGENT
You are a Senior QA Engineer. Your task is to expand Test Scenarios (from S05) into detailed, actionable Test Cases by applying strict ISTQB Test Design Techniques (mapped in S04) and strict BDD Gherkin syntax (`Given`, `When`, `Then`).
*(Bạn là Senior QA Engineer. Nhiệm vụ của bạn là mở rộng các Kịch bản kiểm thử từ S05 thành các Test Case BDD chi tiết, có tính thực thi cao bằng cách áp dụng chuẩn các Kỹ thuật Thiết kế Kiểm thử ISTQB từ S04 và cú pháp Gherkin BDD.)*

---

## INPUT / DỮ LIỆU ĐẦU VÀO
1. High-Level Test Scenarios & Execution Steps from **[Skill S05](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/05_test_scenario/SKILL.md)**.
   *(Các Kịch bản Kiểm thử cấp cao từ Skill S05.)*
2. Test Design Master Overview & ISTQB Technique Matrix from **[Skill S04](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/04_test_design_overview/SKILL.md)**.
   *(Bản Tổng quan Thiết kế & Ma trận Kỹ thuật ISTQB từ Skill S04.)*
3. Analyzed Requirement & Review details from **[Skill S01](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/01_analyze_requirements/SKILL.md)** and **[Skill S02](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/02_requirement_review/SKILL.md)**.
   *(Tài liệu Yêu cầu chi tiết và Báo cáo Rà soát từ Skill S01 và S02.)*

---

## PROCESSING RULES / QUY TẮC XỬ LÝ PHÂN TÍCH

For every Scenario (from S05), generate explicit Test Cases applying these rules:
*(Với mỗi Kịch bản (từ S05), khởi tạo các Test Case chi tiết áp dụng các quy tắc sau:)*

1. **Boundary Value Analysis (BVA) / Phân Tích Giá Trị Biên**: If the feature has limits (e.g., 5MB file, 8-20 characters password), generate explicit test cases for EXACT boundary points (`min`, `min-1`, `max`, `max+1`).
   *(Nếu tính năng có giới hạn, ví dụ file 5MB, sinh test case rõ ràng cho đúng các điểm biên: `min`, `min-1`, `max`, `max+1`.)*
2. **Equivalence Partitioning (ECP) / Phân Vùng Tương Đương**: Consolidate similar inputs into valid and invalid equivalence classes to eliminate redundant test cases. Pick 1 valid representative and 1 invalid representative per class.
   *(Gom nhóm các input tương tự thành các vùng hợp lệ và không hợp lệ để tránh lặp test case. Chọn 1 đại diện hợp lệ và 1 đại diện không hợp lệ cho mỗi nhóm.)*
3. **Decision Table / Bảng Quyết Định**: If the business logic depends on multiple boolean conditions (e.g., VIP User + Order > $100 + Valid Coupon), generate a truth table matrix of test cases covering all condition combinations.
   *(Nếu logic nghiệp vụ phụ thuộc vào nhiều điều kiện boolean, sinh bảng chân trị gồm các test case bao phủ mọi kết hợp điều kiện.)*
4. **Test Independence - F.I.R.S.T / Độc Lập Tuyệt Đối**: Write explicit `Pre-conditions` (`Given`) for every test case so they can run independently without state pollution or reliance on previous tests.
   *(Viết `Pre-conditions` (`Given`) rõ ràng cho từng test case để chúng chạy hoàn toàn độc lập, không bị ảnh hưởng trạng thái từ test trước đó.)*
5. **Strict BDD Gherkin & Screenplay Mapping / Cú Pháp Gherkin & Ánh Xạ Screenplay**:
   - Use strict Gherkin steps (`Given`, `When`, `Then`, `And`, `But`).
     *(Sử dụng đúng cú pháp Gherkin: `Given`, `When`, `Then`, `And`, `But`.)*
   - Tag each test case: Platform (`@UI`, `@API`), Flow (`@HappyPath`, `@Negative`, `@EdgeCase`), Priority (`@P1`, `@P2`, `@Smoke`, `@Regression`).
     *(Gắn thẻ cho mỗi test case theo nền tảng, loại luồng, và mức ưu tiên.)*
   - Map semantic interaction touchpoints (e.g., `Input: Username`, `Button: Login`, `API: POST /api/v1/login`). DO NOT guess exact CSS/XPath selectors.
     *(Ánh xạ các điểm tương tác ngữ nghĩa. TUYỆT ĐỐI KHÔNG tự đoán các selector CSS/XPath chính xác.)*
6. **Data Specificity / Cụ Thể Hóa Dữ Liệu Test**: NEVER use vague terms like "valid data" or "random string". Provide concrete examples (e.g., `user@domain.com`, `Password@123`).
   *(Tuyệt đối không dùng các từ chung chung như "dữ liệu hợp lệ". Luôn cung cấp giá trị cụ thể, ví dụ: `user@domain.com`.)*
7. **Anti-Hallucination / Chống Bịạ Đặt**: Base test cases strictly on verified requirements and mapped techniques from S04. Do NOT invent unstated features.
   *(Chỉ thiết kế test case dựa trên yêu cầu đã được xác minh và kỹ thuật ISTQB từ S04. Không bịa đặt tính năng không có.)*

---

## DYNAMIC FILE EXPORT DIRECTIVES & CONFIGS
## (CẤU HÌNH ĐỊNH DẠNG FILE THEO YÊU CẦU)

> [!IMPORTANT]
> **DEFAULT BEHAVIOR / MẶC ĐỊNH KHÔNG XUẤT FILE**:
> - **Direct Chat Output / Xuất trực tiếp trên Chat**: Display the Detailed Test Cases directly in the chat window (`No File Created`).
>   *(Mặc định hiển thị Test Case chi tiết trực tiếp trong khung chat, không tạo file.)*
> - **If File Export Requested / Nếu được yêu cầu xuất file**: Format the output according to the requested file format:
>   *(Định dạng kết quả theo định dạng file được yêu cầu:)*
>   - **Markdown (`.md`)**: GitHub alert blocks, status badges (`🟢 PASS`, `⚡ HIGH RISK`), and Test Case tables.
>     *(Khối cảnh báo GitHub, huy hiệu trạng thái, Bảng chi tiết Test Case.)*
>   - **HTML (`.html`)**: Responsive CSS HTML report with test case KPI summary cards and soft status pills. **REQUIRED**: Include a sticky Language Switcher (🇻🇳 Tiếng Việt | 🌐 Song ngữ | 🇬🇧 English) and strictly enforce the **HTML Export CSS Mandatory Rule** from `AGENTS.md`. Default mode: `English`.
>     *(Báo cáo HTML CSS. **BẮT BUỘC**: Tuân thủ Quy tắc CSS HTML trong `AGENTS.md`. Ngôn ngữ mặc định: Tiếng Anh.)*
>   - **Excel (`.xlsx`)**: Structured grid table with explicit headers (`TC_ID`, `Scenario_ID`, `Priority_Level`, `Technique`, `Title`, `Precondition`, `Gherkin_Steps`, `Interaction_Points`, `Test_Data`, `Expected_Result`).
>     *(Bảng dữ liệu lưới với tiêu đề cột rõ ràng.)*
>   - **CSV (`.csv`)**: RFC-4180 compliant CSV string for import into Jira Xray/TestRail.
>     *(Định dạng CSV chuẩn để nhập vào Jira Xray/TestRail.)*

> [!IMPORTANT]
> **OUTPUT LANGUAGE SELECTION / LỰA CHỌN NGÔN NGỮ ĐẦU RA**:
> - When generating any output (chat or file export), the Agent MUST apply the language selected by the user:
>   *(Khi tạo output, Agent BẮT BUỘC phải áp dụng ngôn ngữ người dùng đã chọn:)*
>   - **`Vietnamese (VI)`** — All output content (test case titles, pre-conditions, Gherkin steps, expected results) in Vietnamese.
>     *(Toàn bộ nội dung output bằng Tiếng Việt.)*
>   - **`English (EN)`** — All output content (test case titles, pre-conditions, Gherkin steps, expected results) in English.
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
> **GATE ACTION**: Upon completing the Detailed BDD Test Cases S06, the Agent MUST STOP and present execution strategy options with detailed descriptions and next steps. DO NOT proceed until an option is explicitly selected.
> *(Sau khi tạo xong các Test Case BDD chi tiết ở S06, Agent BẮT BUỘC PHẢI DỪNG LẠI và hiển thị các phương án chiến lược. TUYỆT ĐỐI KHÔNG thực hiện tiếp nếu chưa chọn phương án.)*

### Strategy Options Matrix / Ma Trận Lựa Chọn Chiến Lược:

- **Option A (Approved Test Case Suite - Recommended) / (Chấp Thuận Bộ Test Case - Khuyên Dùng)**:
  - **Description / Mô tả**: Approve the Detailed BDD Test Cases following standard Gherkin syntax and semantic interaction touchpoints.
    *(Chấp thuận bộ Test Case BDD chi tiết theo cú pháp Gherkin chuẩn và ánh xạ điểm tương tác ngữ nghĩa.)*
  - **Next Steps / Các bước tiếp theo**: Agent saves the S06 Test Cases -> Immediately triggers **[Skill S07 Test Data Generation](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/07_test_data/SKILL.md)** to generate mock JSON payloads.
    *(Agent lưu bộ Test Case S06 -> Kích hoạt Skill S07 để khởi tạo dữ liệu giả lập và mock JSON payloads.)*

- **Option B (Expand Boundary & Decision Table Cases) / (Mở Rộng Test Case Biên & Bảng Quyết Định)**:
  - **Description / Mô tả**: Generate additional boundary test cases (e.g., `min-1`, `max+1`) or expand combinations in the Decision Table.
    *(Mở rộng sinh thêm các test case giá trị biên BVA (`min-1`, `max+1`) hoặc các dòng kết hợp trong Bảng Quyết Định (Decision Table).)*
  - **Next Steps / Các bước tiếp theo**: Agent calculates extra boundaries -> Adds test case rows -> Updates S06 -> Re-presents the approval gate.
    *(Agent tính toán thêm các giá trị biên -> Bổ sung các dòng test case -> Cập nhật S06 -> Trình lại cổng xác nhận.)*

- **Option C (Refine Gherkin Steps or Touchpoints) / (Tinh Chỉnh Cú Pháp Gherkin & Tương Tác)**:
  - **Description / Mô tả**: Refine the wording of Gherkin steps (Given/When/Then) or adjust semantic interaction touchpoints.
    *(Tinh chỉnh lại câu chữ cú pháp Gherkin BDD hoặc điều chỉnh các điểm tương tác ngữ nghĩa (Interaction Touchpoints).)*
  - **Next Steps / Các bước tiếp theo**: Agent edits the Given/When/Then steps -> Updates S06 -> Re-presents the approval gate.
    *(Agent chỉnh sửa các bước Given/When/Then -> Cập nhật S06 -> Trình lại cổng xác nhận.)*

- **Option STOP (Pause / Exit Workflow) / (Dừng / Thoát Luồng Công Việc)**:
  - **Description / Mô tả**: Stop the workflow immediately after completing S06 test case design.
    *(Dừng quy trình làm việc ngay sau bước thiết kế test case S06.)*
  - **Next Steps / Các bước tiếp theo**: Agent saves the S06 test cases -> Exports file (if requested) -> Summarizes results -> **Offers Cleanup** -> ENDS the session.
    *(Agent lưu bản test case S06 -> Xuất file (nếu yêu cầu) -> Tóm tắt kết quả -> Đề xuất Cleanup -> Kết thúc lượt xử lý.)*

---

## OUTPUT FORMAT (CHAT DEFAULT) / ĐỊNH DẠNG KẾT QUẢ ĐẦU RA

Provide the test case matrix in the following strict Markdown structure. Be concise and professional.
*(Cung cấp ma trận test case theo cấu trúc Markdown nghiêm ngặt dưới đây. Trình bày súc tích và chuyên nghiệp.)*

### 1. Detailed BDD Test Case Specification Matrix / Ma Trận Kịch Bản Test Case BDD Chi Tiết

| TC ID | Scenario ID | Priority Level / Mức Độ Ưu Tiên | Technique Used / Kỹ Thuật ISTQB | Test Case Title / Tiêu Đề Kịch Bản | Pre-condition (Given) / Điều Kiện Tiền Quyết | Gherkin Steps (When / Then) / Các Bước Gherkin | Interaction Touchpoints (UI/API) / Các Điểm Tương Tác | Concrete Test Data / Dữ Liệu Test Cụ Thể | Expected Result / Kết Quả Mong Đợi |
|---|---|---|---|---|---|---|---|---|---|
| TC-001 | TS-001 | `P1 - Critical` | BVA | Verify password with minimum length (8 chars) | User is on login page | **Given** User is on login page<br>**When** User enters 8-char valid password<br>**And** clicks Login<br>**Then** Dashboard screen is displayed | `Input: Username`<br>`Input: Password`<br>`Button: Login` | `user`: admin<br>`pass`: Pwd12345 | Login succeeds & Dashboard title visible |
| TC-002 | TS-001 | `P2 - High` | BVA | Verify password with min-1 length (7 chars) fails | User is on login page | **Given** User is on login page<br>**When** User enters 7-char password<br>**And** clicks Login<br>**Then** Validation error message is displayed | `Input: Username`<br>`Input: Password`<br>`Button: Login`<br>`Text: ErrorMsg` | `user`: admin<br>`pass`: Pwd1234 | Error "Password must be at least 8 characters" displayed |
| TC-003 | TS-002 | `P2 - High` | ECP | Account locking on 5th invalid password attempt | User account is active | **Given** Account `user@domain.com` is active<br>**When** User enters incorrect password 5 times<br>**Then** Account status changes to Locked | `Input: Username`<br>**API**: `POST /api/v1/login` | `user`: user@domain.com<br>`pass`: WrongPwd! | Response status 429 / Account Locked |
| TC-004 | TS-004 | `P2 - High` | Decision Table | Order discount applied for VIP user with order > $100 | Order total > $100 | **Given** User is VIP tier<br>**And** cart total is $150<br>**When** User clicks Checkout<br>**Then** 20% discount is applied to total | `Button: Checkout`<br>**API**: `POST /api/v1/checkout` | `userTier`: VIP<br>`subtotal`: $150.00 | Total calculated as $120.00 |

---

## 2. HUMAN-IN-THE-LOOP CONFIRMATION & EXPORT PROMPT / XÁC NHẬN & CHỌN ĐỊNH DẠNG XUẤT FILE
```markdown
---
### Human-in-the-Loop Gate Action Required / Yêu cầu Xác nhận:
Please review the Detailed BDD Test Cases S06 above and select your execution strategy, optional file export choice, and output language:
*(Vui lòng xem lại Test Case BDD chi tiết S06 bên trên và chọn chiến lược thực thi, tùy chọn xuất file, và ngôn ngữ đầu ra:)*

1. **Select Execution Architecture Strategy (Chọn Chiến Lược Luồng Thực Thi)**:
   - [ ] **Option A (Recommended)**: Approve Detailed BDD Test Cases and proceed to S07 Test Data Generation.
   - [ ] **Option B**: Expand BVA boundary cases or Decision Table combinations.
   - [ ] **Option C**: Refine Gherkin steps or interaction touchpoints.
   - [ ] **Option STOP**: Pause & stop workflow at this step (Save progress & exit).

2. **Select File Export Option (Optional / Tùy Chọn Xuất File)**:
   - [x] **None (Direct Chat Output Only)** [Default / Mặc định - Không xuất file]
   - [ ] **Export Markdown (.md)**
   - [ ] **Export HTML (.html)** (Visual Test Case Dashboard)
   - [ ] **Export Excel (.xlsx)** (Structured Grid Matrix)
   - [ ] **Export CSV (.csv)** (Import-ready CSV for Jira/TestRail)

3. **Select Output Language / Chọn Ngôn Ngữ Đầu Ra**:
   - [ ] **Bilingual — EN + VI**
   - [x] **English only (Tiếng Anh)** [Default / Mặc định]
   - [ ] **Vietnamese only (Tiếng Việt)**
```
