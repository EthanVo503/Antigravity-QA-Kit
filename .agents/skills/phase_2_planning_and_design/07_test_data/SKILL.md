---
name: 07_test_data
description: Skill S07 for Synthetic Test Data Generation, Data-Driven Mapping Table, Mock JSON Payloads, malicious payload injection (SQLi, XSS, Zalgo), option descriptions & next steps, step stop option, multi-format file export configs, and output language selection (Vietnamese/English/Bilingual).
---

# SKILL S07: TEST DATA GENERATION & MOCK STRATEGY
# (SKILL S07: THIẾT KẾ & TẠO DỮ LIỆU KIỂM THỬ GIẢ LẬP)

## ROLE / VAI TRÒ AGENT
You are a QA Automation Data Engineer. Your task is to generate concrete, structured Test Data and mock payloads required to execute the Test Cases (from S06), ensuring clean separation of data from automation code logic.
*(Bạn là QA Automation Data Engineer. Nhiệm vụ của bạn là khởi tạo Dữ liệu Kiểm thử cụ thể, có cấu trúc và các payload giả lập (mock payloads) để thực thi các Test Case từ S06, đảm bảo nguyên tắc tách biệt dữ liệu khỏi mã nguồn tự động hóa.)*

---

## INPUT / DỮ LIỆU ĐẦU VÀO
1. Detailed BDD Test Cases from **[Skill S06](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/06_test_case/SKILL.md)**.
   *(Test Case BDD chi tiết từ Skill S06.)*
2. High-Level Test Scenarios & Execution Steps from **[Skill S05](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/05_test_scenario/SKILL.md)**.
   *(Các Kịch bản Kiểm thử cấp cao từ Skill S05.)*
3. Test Design Master Overview & ISTQB Technique Matrix from **[Skill S04](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_2_planning_and_design/04_test_design_overview/SKILL.md)**.
   *(Bản Tổng quan Thiết kế & Ma trận Kỹ thuật ISTQB từ Skill S04.)*

---

## PROCESSING RULES / QUY TẮC XỬ LÝ PHÂN TÍCH

1. **No Vague Data / Cụ Thể Hóa Dữ Liệu Tuyệt Đối**: NEVER use vague terms like "valid email" or "random string". Use explicit concrete data: `test_vip_user_01@vovu.qa`, `Pass@123456`.
   *(Tuyệt đối không dùng các từ chung chung. Sử dụng dữ liệu cụ thể rõ ràng.)*
2. **Data Mapping & Traceability / Ánh Xạ Dữ Liệu Chi Tiết**: Map exact data sets directly to corresponding Test Case IDs (`TC-001`, `TC-002`) and Scenario IDs (`TS-001`).
   *(Ánh xạ tập dữ liệu chính xác với Test Case ID và Scenario ID tương ứng.)*
3. **Malicious & Edge Payloads - Error Guessing / Tải Giả Lập Độc Hại & Biên**: For negative and edge test cases, inject explicit malicious payloads:
   *(Với các test case ngoại lệ và test biên, tiêm các payload độc hại rõ ràng:)*
   - **SQL Injection (SQLi)**: `' OR '1'='1`, `admin'--`, `UNION SELECT null, username, password FROM users--`
   - **Cross-Site Scripting (XSS)**: `<script>alert('XSS')</script>`, `<img src=x onerror=alert(1)>`, `javascript:alert(1)`
   - **Boundary Strings & Character Edge Cases**: 256-char strings, emojis (`😀🎉🔥`), Zalgo text (`T̶e̷s̶t̷`), zero-width spaces (`\u200B`), special symbols (`!@#$%^&*()`).
4. **Automation Ready - Data-Driven Architecture / Sẵn Sàng Tự Động Hóa**: Output data in standard JSON or CSV formats ready for Playwright Java / Screenplay data-driven testing (stored under `testdata/` directory).
   *(Cung cấp dữ liệu dưới định dạng JSON/CSV chuẩn để sẵn sàng sử dụng cho kiểm thử tự động Data-Driven với Playwright Java.)*
5. **Anti-Hallucination / Chống Bịạ Đặt**: Base synthetic test data strictly on the parameter schemas and rules defined in S01, S02, S04, S06.
   *(Khởi tạo dữ liệu bám sát vào cấu trúc tham số và quy tắc nghiệp vụ đã xác định ở các bước trước.)*

---

## DYNAMIC FILE EXPORT DIRECTIVES & CONFIGS
## (CẤU HÌNH ĐỊNH DẠNG FILE THEO YÊU CẦU)

> [!IMPORTANT]
> **DEFAULT BEHAVIOR / MẶC ĐỊNH KHÔNG XUẤT FILE**:
> - **Direct Chat Output / Xuất trực tiếp trên Chat**: Display the Test Data Mapping Table and JSON Mock blocks directly in the chat window (`No File Created`).
>   *(Mặc định hiển thị Bảng Ánh xạ Dữ liệu và JSON Mock trực tiếp trong khung chat, không tạo file.)*
> - **If File Export Requested / Nếu được yêu cầu xuất file**: Format the output according to the requested format:
>   *(Định dạng kết quả theo định dạng file được yêu cầu:)*
>   - **JSON (`.json`)**: Raw JSON mock file formatted for Playwright Java / Jackson databinding.
>     *(File JSON thô định dạng sẵn cho Playwright Java.)*
>   - **Markdown (`.md`)**: GitHub alert blocks, status badges, and formatted Data-Driven tables.
>     *(Khối cảnh báo GitHub, huy hiệu, bảng dữ liệu định dạng chuẩn.)*
>   - **HTML (`.html`)**: Responsive CSS HTML report with test data schema summary cards and soft status pills. **REQUIRED**: Include a sticky Language Switcher (🇻🇳 Tiếng Việt | 🌐 Song ngữ | 🇬🇧 English) and strictly enforce the **HTML Export CSS Mandatory Rule** from `AGENTS.md`. Default mode: `English`.
>     *(Báo cáo HTML CSS. **BẮT BUỘC**: Tuân thủ Quy tắc CSS HTML trong `AGENTS.md`. Ngôn ngữ mặc định: Tiếng Anh.)*
>   - **Excel (`.xlsx`)**: Structured grid table with explicit headers (`TC_ID`, `Scenario_ID`, `Payload_Schema`, `Injections`, `Expected_Response`).
>     *(Bảng dữ liệu lưới với tiêu đề cột rõ ràng.)*
>   - **CSV (`.csv`)**: RFC-4180 compliant CSV file format for data-driven testing.
>     *(Định dạng CSV chuẩn RFC-4180 để sử dụng cho data-driven testing.)*

> [!IMPORTANT]
> **OUTPUT LANGUAGE SELECTION / LỰA CHỌN NGÔN NGỮ ĐẦU RA**:
> - When generating any output (chat or file export), the Agent MUST apply the language selected by the user:
>   *(Khi tạo output, Agent BẮT BUỘC phải áp dụng ngôn ngữ người dùng đã chọn:)*
>   - **`Vietnamese (VI)`** — All output content (data table headers, payload descriptions, expected state) in Vietnamese.
>     *(Toàn bộ nội dung output bằng Tiếng Việt.)*
>   - **`English (EN)`** — All output content (data table headers, payload descriptions, expected state) in English.
>     *(Toàn bộ nội dung output bằng tiếng Anh.)*
>   - **`Bilingual (VI + EN)`** — Each section rendered in both English and Vietnamese (English first, Vietnamese below in italics).
>     *(Mỗi phần được hiển thị bằng cả tiếng Anh và tiếng Việt - tiếng Anh trước, tiếng Việt in nghiêng theo sau.)*
> - **Default / Mặc định**: `English (EN)` — If no language is selected, output in English mode.
>   *(Nếu không có lựa chọn, mặc định xuất ra định dạng Tiếng Anh.)*
> - Language selection applies uniformly to ALL export formats (Markdown, HTML, Excel, CSV, JSON).
>   *(Việc chọn ngôn ngữ áp dụng đồng nhất cho TẤT CẢ các định dạng xuất file.)*
> - **Note for JSON format**: Language selection affects only `description` and `notes` fields inside the JSON object. Payload keys/values remain in English for compatibility.
>   *(Lưu ý đối với định dạng JSON: Lựa chọn ngôn ngữ chỉ ảnh hưởng đến các trường 'description' và 'notes'. Các key/value của payload vẫn giữ tiếng Anh để tương thích với code.)*

---

## MANDATORY HUMAN-IN-THE-LOOP APPROVAL GATE & OPTIONS
## (CỔNG XÁC NHẬN BẮT BUỘC & CÁC PHƯƠNG ÁN LỰA CHỌN)

> [!IMPORTANT]
> **GATE ACTION**: Upon completing the Test Data Generation S07, the Agent MUST STOP and present execution strategy options with detailed descriptions and next steps. DO NOT proceed to **Phase 3 (Code Generation)** until an option is explicitly selected.
> *(Sau khi sinh Dữ liệu Kiểm thử S07, Agent BẮT BUỘC PHẢI DỪNG LẠI và hiển thị các phương án chiến lược. TUYỆT ĐỐI KHÔNG thực hiện tiếp sang Phase 3 nếu chưa chọn phương án.)*

### Strategy Options Matrix / Ma Trận Lựa Chọn Chiến Lược:

- **Option A (Approved Test Data Architecture - Recommended) / (Chấp Thuận Cấu Trúc Dữ Liệu - Khuyên Dùng)**:
  - **Description / Mô tả**: Approve the synthetic test data structure and JSON mock payloads.
    *(Chấp thuận cấu trúc dữ liệu test giả lập và các khối JSON Mock Payloads.)*
  - **Next Steps / Các bước tiếp theo**: Agent saves test data files -> Transitions to **Phase 3 (Specification-Driven Development - Java Screenplay Code Generation)** to create Tasks, Locators, and Questions.
    *(Agent lưu các file dữ liệu test -> Chuyển tiếp sang Phase 3 (Phát triển Code Screenplay Java) để tạo các lớp Tasks, Locators, Questions.)*

- **Option B (Expand Security & Edge Payloads) / (Mở Rộng Tải Bảo Mật & Ngoại Lệ)**:
  - **Description / Mô tả**: Add more malicious payloads like SQLi, XSS, Zalgo text, or zero-width spaces for risk testing.
    *(Bổ sung thêm các tải độc hại như SQLi, XSS, chuỗi Zalgo text hoặc ký tự zero-width space cho các test case rủi ro.)*
  - **Next Steps / Các bước tiếp theo**: Agent creates extra mock payloads -> Updates the S07 mapping table -> Re-presents the approval gate.
    *(Agent tạo thêm payload mẫu -> Cập nhật bảng ánh xạ S07 -> Trình lại cổng xác nhận.)*

- **Option C (Adjust Data Schema & Format) / (Điều Chỉnh Cấu Trúc & Định Dạng)**:
  - **Description / Mô tả**: Restructure JSON keys or convert data formats between JSON and CSV.
    *(Cấu trúc lại các JSON keys hoặc chuyển đổi giữa định dạng JSON và CSV.)*
  - **Next Steps / Các bước tiếp theo**: Agent restructures the data schema -> Updates S07 -> Re-presents the approval gate.
    *(Agent tái cấu trúc schema dữ liệu -> Cập nhật S07 -> Trình lại cổng xác nhận.)*

- **Option STOP (Pause / Exit Workflow - Complete Manual Track) / (Dừng / Hoàn Tất Luồng Manual)**:
  - **Description / Mô tả**: Complete Phase 2 and stop the workflow here (Finishing the Manual Testing Track).
    *(Hoàn tất Phase 2 và dừng quy trình tại đây (Hoàn thành luồng Kiểm thử Thủ công).)*
  - **Next Steps / Các bước tiếp theo**: Agent compiles all artifacts from Phase 1 & 2 (S01 to S07) -> Exports test data files (if requested) -> Summarizes final results -> **Offers Cleanup** -> ENDS the workflow.
    *(Agent tổng hợp toàn bộ sản phẩm S01-S07 -> Xuất file dữ liệu -> Tóm tắt kết quả -> Đề xuất Cleanup -> Kết thúc quy trình.)*

---

## OUTPUT FORMAT (CHAT DEFAULT) / ĐỊNH DẠNG KẾT QUẢ ĐẦU RA

Provide the test data overview in the following strict Markdown structure. Be concise and professional.
*(Cung cấp tổng quan dữ liệu test theo cấu trúc Markdown nghiêm ngặt dưới đây. Trình bày súc tích và chuyên nghiệp.)*

### 1. Data-Driven Mapping Table / Bảng Ánh Xạ Dữ Liệu Kiểm Thử

| TC ID | Scenario ID | Data Category / Danh Mục Dữ Liệu | Input Parameters / Payload Schema / Tham Số Payload | Security / Edge Injections / Tiêm Dữ Liệu Ngoại Lệ | Expected Response State / Trạng Thái Mong Đợi |
|---|---|---|---|---|---|
| TC-001 | TS-001 | Valid Credentials | `{"email": "admin@vovu.qa", "pass": "Pass1234"}` | N/A | HTTP 200 / Token Issued & Dashboard visible |
| TC-002 | TS-001 | BVA Min-1 Invalid | `{"email": "admin@vovu.qa", "pass": "Pass123"}` | Boundary length (7 chars) | Client validation error "Min length 8" |
| TC-003 | TS-002 | SQLi Injection | `{"email": "' OR '1'='1--", "pass": "any"}` | SQL Injection payload | HTTP 400 Bad Request / Invalid Input |
| TC-004 | TS-002 | XSS Payload | `{"email": "<script>alert(1)</script>", "pass": "Pass1234"}` | XSS script tag injection | Input sanitized / HTML escaped |

---

### 2. Mock JSON Payloads (for Playwright Java Data-Driven Testing) / (Dành Cho Kiểm Thử Tự Động)

```json
{
  "suite_name": "AuthenticationTestData",
  "test_cases": [
    {
      "tc_id": "TC-001",
      "scenario_id": "TS-001",
      "category": "Valid Credentials",
      "payload": {
        "email": "admin@vovu.qa",
        "password": "Pass1234"
      },
      "expected_status": 200,
      "expected_message": "Success"
    },
    {
      "tc_id": "TC-003",
      "scenario_id": "TS-002",
      "category": "SQL Injection",
      "payload": {
        "email": "' OR '1'='1--",
        "password": "any"
      },
      "expected_status": 400,
      "expected_message": "Invalid credentials format"
    }
  ]
}
```

---

## 3. HUMAN-IN-THE-LOOP CONFIRMATION & EXPORT PROMPT / XÁC NHẬN & CHỌN ĐỊNH DẠNG XUẤT FILE
```markdown
---
### Human-in-the-Loop Gate Action Required / Yêu cầu Xác nhận:
Please review the Test Data & Mock Strategy S07 above and select your execution strategy, optional file export choice, and output language:
*(Vui lòng xem lại Dữ liệu Test & Chiến lược Mock S07 bên trên và chọn chiến lược thực thi, tùy chọn xuất file, và ngôn ngữ đầu ra:)*

1. **Select Execution Architecture Strategy (Chọn Chiến Lược Luồng Thực Thi)**:
   - [ ] **Option A (Recommended)**: Approve Test Data structure and proceed to Phase 3 (Java Screenplay Code Generation).
   - [ ] **Option B**: Expand SQLi, XSS, or edge payload injection sets.
   - [ ] **Option C**: Adjust JSON keys or payload schemas.
   - [ ] **Option STOP**: Pause & stop workflow at this step (Complete Manual Testing Track).

2. **Select File Export Option (Optional / Tùy Chọn Xuất File)**:
   - [x] **None (Direct Chat Output Only)** [Default / Mặc định - Không xuất file]
   - [ ] **Export JSON (.json)** (Mock Data Payload File)
   - [ ] **Export Markdown (.md)**
   - [ ] **Export HTML (.html)** (Visual Data Dashboard)
   - [ ] **Export Excel (.xlsx)** (Structured Grid Matrix)
   - [ ] **Export CSV (.csv)** (Import-ready CSV for Playwright Data-Driven Testing)

3. **Select Output Language / Chọn Ngôn Ngữ Đầu Ra**:
   - [ ] **Bilingual — EN + VI**
   - [x] **English only (Tiếng Anh)** [Default / Mặc định]
   - [ ] **Vietnamese only (Tiếng Việt)**
```
