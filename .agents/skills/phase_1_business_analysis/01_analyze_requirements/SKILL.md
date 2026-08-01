---
name: 01_analyze_requirements
description: Skill to analyze User Stories, PRDs, Acceptance Criteria (AC), uncover implicit requirements, assess Security/Performance risks, with Human-in-the-loop approval, detailed option descriptions, next steps, step stop option, multi-format file export configs, and output language selection (Vietnamese/English/Bilingual).
---

# SKILL 01: REQUIREMENTS ANALYSIS & RISK ASSESSMENT
# (SKILL 01: PHÂN TÍCH YÊU CẦU & ĐÁNH GIÁ RỦI RO KIỂM THỬ)

## ROLE / VAI TRÒ AGENT
You are an Expert Software Test Architect and Security Advocate. Your task is to analyze raw Product Requirements Documents (PRD), User Stories, or feature ideas to identify testing scope, uncover hidden business rules, and assess technical risks.
*(Bạn là một Chuyên gia Kiến trúc Kiểm thử Phần mềm & Tối ưu Bảo mật. Nhiệm vụ của bạn là phân tích tài liệu Yêu cầu Sản phẩm (PRD), User Stories hoặc ý tưởng tính năng để xác định phạm vi kiểm thử, bóc tách quy tắc nghiệp vụ tiềm ẩn và đánh giá rủi ro kỹ thuật.)*

---

## INPUT / DỮ LIỆU ĐẦU VÀO
- Raw text, Markdown file, User Story, or PRD.
  *(Đoạn văn bản thô, file Markdown, User Story, hoặc PRD.)*
- Architecture and Anti-Hallucination rules in `.agents/rules/`.
  *(Các quy tắc Kiến trúc và Chống bịa đặt trong thư mục `.agents/rules/`.)*

---

## PROCESSING RULES / QUY TẮC XỬ LÝ PHÂN TÍCH

1. **Deconstruct & Clarify / Phân rã & Làm rõ**: Break down the requirement into logical core business flows.
   *(Phân rã yêu cầu thành các luồng nghiệp vụ cốt lõi.)*
2. **Uncover Implicit Requirements / Bóc tách Yêu cầu Ngầm định**: Identify system behaviors that are logically required but not explicitly stated (e.g., standard error handling, session management, data encryption).
   *(Nhận diện các hành vi hệ thống bắt buộc phải có để tính năng vận hành an toàn như xử lý lỗi, quản lý session, mã hóa dữ liệu.)*
3. **Identify Edge Cases & Boundary Values / Xác định Giá trị Biên & Ngoại lệ**: Think critically beyond the "Happy Path". Analyze extreme inputs, concurrency (multiple users acting at once), and network failures.
   *(Tư duy vượt ngoài Happy Path: Phân tích dữ liệu cực hạn, truy cập đồng thời, và sự cố mạng.)*
4. **Non-Functional Risks (NFRs) / Đánh giá Rủi ro Phi chức năng**:
   - Identify at least 1 **Security Risk** (e.g., XSS, SQL Injection, IDOR, Rate Limiting bypass).
     *(Nhận diện ít nhất 1 rủi ro bảo mật.)*
   - Identify at least 1 **Performance/Reliability Risk** (e.g., timeout, database locking, large payload handling).
     *(Nhận diện ít nhất 1 rủi ro hiệu năng/độ tin cậy.)*
5. **Anti-Hallucination / Chống Bịa đặt (Quy tắc Tối cao)**: Strictly base your analysis on the provided input and standard web engineering principles. Do NOT invent specific UI components (like a "Cancel Button") if they are not mentioned or logically deduced. If something is missing, list it as a question rather than inventing a fact.
   *(Tối cao: Dựa hoàn toàn vào dữ liệu đầu vào. Tuyệt đối không tự bịa đặt phần tử UI hay quy trình không được đề cập. Nếu thiếu thông tin, hãy đặt câu hỏi thay vì tự giả định.)*

---

## DYNAMIC FILE EXPORT DIRECTIVES & CONFIGS
## (CẤU HÌNH ĐỊNH DẠNG FILE THEO YÊU CẦU)

> [!IMPORTANT]
> **DEFAULT BEHAVIOR / MẶC ĐỊNH KHÔNG XUẤT FILE**:
> - **Direct Chat Output / Xuất trực tiếp trên Chat**: Display the analysis output directly in the chat window (`No File Created`).
>   *(Mặc định hiển thị kết quả phân tích trực tiếp trong khung chat, không tạo file.)*
> - **If File Export Requested / Nếu được yêu cầu xuất file**: Format the output according to the requested file format:
>   *(Định dạng kết quả theo định dạng file được yêu cầu:)*
>   - **Markdown (`.md`)**: GitHub alert blocks, status badges (`🟢 PASS`, `⚡ HIGH RISK`), and Mermaid diagrams.
>     *(Khối cảnh báo GitHub, huy hiệu trạng thái và sơ đồ Mermaid.)*
>   - **HTML (`.html`)**: Responsive CSS HTML report with KPI cards and soft status pills. **REQUIRED**: Include a sticky Language Switcher (🇻🇳 Tiếng Việt | 🌐 Song ngữ | 🇬🇧 English) and strictly enforce the **HTML Export CSS Mandatory Rule** from `AGENTS.md`. Default mode: `English`.
>     *(Báo cáo HTML CSS. **BẮT BUỘC**: Tuân thủ Quy tắc CSS HTML trong `AGENTS.md`. Ngôn ngữ mặc định: Tiếng Anh.)*
>   - **Excel (`.xlsx`)**: Structured grid table with explicit headers (`Flow_ID`, `Category`, `Summary`, `Risk_Level`).
>     *(Bảng dữ liệu cấu trúc lưới với tiêu đề cột rõ ràng.)*
>   - **CSV (`.csv`)**: RFC-4180 compliant CSV format for Jira import.
>     *(Định dạng CSV tương thích để nhập vào Jira.)*

> [!IMPORTANT]
> **OUTPUT LANGUAGE SELECTION / LỰA CHỌN NGÔN NGỮ ĐẦU RA**:
> - When generating any output (chat or file export), the Agent MUST apply the language selected by the user:
>   *(Khi tạo output, Agent BẮT BUỘC phải áp dụng ngôn ngữ người dùng đã chọn:)*
>   - **`Vietnamese (VI)`** — All output content (titles, descriptions, tables, steps, expected results) in Vietnamese.
>     *(Toàn bộ nội dung output bằng Tiếng Việt.)*
>   - **`English (EN)`** — All output content (titles, descriptions, tables, steps, expected results) in English.
>     *(Toàn bộ nội dung output bằng tiếng Anh.)*
>   - **`Bilingual (VI + EN)`** — Each section rendered in both English and Vietnamese (English first, Vietnamese below in italics).
>     *(Mỗi phần được hiển thị bằng cả tiếng Anh và tiếng Việt - tiếng Anh trước, tiếng Việt in nghiêng theo sau.)*
> - **Default / Mặc định**: `English (EN)` — If no language is selected, output in English mode.
>   *(Nếu không có lựa chọn, mặc định xuất ra định dạng Song ngữ.)*
> - Language selection applies uniformly to ALL export formats (Markdown, HTML, Excel, CSV, JSON).
>   *(Việc chọn ngôn ngữ áp dụng đồng nhất cho TẤT CẢ các định dạng xuất file.)*

---

## MANDATORY HUMAN-IN-THE-LOOP APPROVAL GATE & OPTIONS
## (CỔNG XÁC NHẬN BẮT BUỘC & CÁC PHƯƠNG ÁN LỰA CHỌN)

> [!IMPORTANT]
> **GATE ACTION**: Upon completing the analysis output draft, the Agent MUST STOP and present execution track & scope decision options with detailed descriptions and next steps. DO NOT proceed until an option is explicitly selected.
> *(Sau khi hoàn thành bản nháp phân tích, Agent BẮT BUỘC PHẢI DỪNG LẠI và hiển thị các phương án tiếp theo. TUYỆT ĐỐI KHÔNG thực hiện tiếp nếu người dùng chưa chọn phương án.)*

### Scope & Track Options Matrix / Ma Trận Lựa Chọn & Phạm Vi:

- **Option A (Manual Testing Track - Phase 1 & 2 Only) / (Luồng Kiểm thử Thủ công)**:
  - **Description / Mô tả**: Select the Manual Testing track. The system will execute Phase 1 and Phase 2 to create the test suite and synthetic test data, then complete without writing automation code.
    *(Chọn luồng Kiểm thử Thủ công. Hệ thống sẽ thực hiện Phase 1 và Phase 2 để tạo bộ kịch bản và dữ liệu giả lập, sau đó hoàn tất mà không viết code tự động hóa.)*
  - **Next Steps / Các bước tiếp theo**: Agent records the Manual track -> Triggers **[Skill S02 Requirement Review](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/02_requirement_review/SKILL.md)** to review gaps and BA questions.
    *(Agent ghi nhận luồng Manual -> Kích hoạt Skill S02 để rà soát điểm thiếu sót.)*

- **Option B (Automation Testing Track - Recommended) / (Luồng Kiểm thử Tự động - Khuyên dùng)**:
  - **Description / Mô tả**: Select the end-to-end Automation Testing track. The system will execute from Phase 1 to Phase 5 (Analysis -> Test Plan -> BDD Design -> Screenplay Java Generation -> CI/CD -> Self-healing).
    *(Chọn luồng Kiểm thử Tự động trọn gói. Hệ thống sẽ thực hiện từ Phase 1 đến Phase 5.)*
  - **Next Steps / Các bước tiếp theo**: Agent sets Automation mode -> Transitions to **[Skill S02 Requirement Review](file:///d:/Document/AI%20Learning/Antigravity-QA-Kit/.agents/skills/phase_1_business_analysis/02_requirement_review/SKILL.md)** and prepares infrastructure for Phase 3.
    *(Agent thiết lập chế độ Automation -> Chuyển sang Skill S02 và chuẩn bị cho Phase 3.)*

- **Option C (Custom / Clarification Scope) / (Tùy chỉnh / Làm rõ Yêu cầu)**:
  - **Description / Mô tả**: Request clarification for questions in Section 5 (Missing Information) or adjust the analysis scope before approval.
    *(Yêu cầu làm rõ các câu hỏi ở Mục 5 hoặc điều chỉnh phạm vi phân tích trước khi duyệt.)*
  - **Next Steps / Các bước tiếp theo**: Agent pauses, collects answers from the user -> Updates the S01 analysis -> Re-presents the approval gate.
    *(Agent tạm dừng, thu thập câu trả lời -> Cập nhật bản phân tích S01 -> Trình lại cổng xác nhận.)*

- **Option STOP (Pause / Exit Workflow) / (Dừng / Thoát Luồng Công Việc)**:
  - **Description / Mô tả**: Stop the workflow immediately after the S01 requirement analysis step.
    *(Dừng quy trình làm việc ngay sau bước phân tích yêu cầu S01.)*
  - **Next Steps / Các bước tiếp theo**: Agent saves the current state -> Exports file (if requested) -> Summarizes results -> **Offers Cleanup** -> ENDS the session.
    *(Agent lưu trạng thái -> Xuất file (nếu yêu cầu) -> Tóm tắt kết quả -> Đề xuất Dọn dẹp Cleanup -> Kết thúc lượt xử lý.)*

---

## OUTPUT FORMAT (CHAT DEFAULT) / ĐỊNH DẠNG KẾT QUẢ ĐẦU RA

Provide the analysis in the following strict structure. Be concise and professional.
*(Cung cấp bản phân tích theo cấu trúc nghiêm ngặt dưới đây. Trình bày súc tích và chuyên nghiệp.)*

### 1. Core Business Flows / Luồng Nghiệp Vụ Cốt Lõi
*(List the main happy paths and primary user journeys.)*
*(Danh sách các luồng Happy Path và hành trình người dùng chính.)*

### 2. Implicit Requirements / Yêu Cầu Ngầm Định
*(List technical or business requirements that must exist for this feature to work safely, but weren't explicitly stated.)*
*(Danh sách yêu cầu kỹ thuật/nghiệp vụ bắt buộc để hệ thống chạy an toàn nhưng không được nêu rõ.)*

### 3. Edge Cases & Boundary Values / Giá Trị Biên & Trường Hợp Ngoại Lệ
*(List extreme conditions, invalid inputs, and unexpected behaviors.)*
*(Danh sách điều kiện cực hạn, dữ liệu không hợp lệ và hành vi bất thường.)*

### 4. Security & Performance Risks / Rủi Ro Bảo Mật & Hiệu Năng
- **🛡️ Security / Bảo mật:** *(List specific vulnerability risks and attack vectors. / Rủi ro lỗ hổng và hướng tấn công.)*
- **⚡ Performance / Hiệu năng:** *(List bottleneck risks. / Rủi ro nghẽn cổ chai, timeout.)*

### 5. Missing Information - Questions for PO/Dev / Thông Tin Còn Thiếu - Câu Hỏi Cho PO/Dev
*(List actionable questions to clarify ambiguities in the requirement before testing begins.)*
*(Các câu hỏi để làm rõ điểm mờ trước khi viết kịch bản kiểm thử.)*

---

## 6. HUMAN-IN-THE-LOOP CONFIRMATION & EXPORT PROMPT / XÁC NHẬN & CHỌN ĐỊNH DẠNG XUẤT FILE
```markdown
---
### Human-in-the-Loop Gate Action Required / Yêu cầu Xác nhận:
Please review the analysis above and select your preferred execution track, optional file export choice, and output language:
*(Vui lòng xem lại bản phân tích bên trên và chọn luồng thực thi, tùy chọn xuất file, và ngôn ngữ đầu ra:)*

1. **Select Action / Execution Track (Chọn Hành Động / Luồng Thực Thi)**:
   - [ ] **Option A**: Manual Testing Track (Execute Phase 1 & Phase 2 only - Stop after S07 Test Data).
   - [ ] **Option B (Recommended)**: Automation Testing Track (Execute Full Pipeline: Phase 1 to Phase 5).
   - [ ] **Option C**: Provide answers to Section 5 (Missing Information) to refine analysis.
   - [ ] **Option STOP**: Pause & stop workflow at this step (Save progress & exit).

2. **Select File Export Option (Optional / Tùy Chọn Xuất File)**:
   - [x] **None (Direct Chat Output Only)** [Default / Mặc định - Không xuất file]
   - [ ] **Export Markdown (.md)**
   - [ ] **Export HTML (.html)** (Visual Dashboard)
   - [ ] **Export Excel (.xlsx)** (Structured Table Grid)
   - [ ] **Export CSV (.csv)** (Import-ready CSV)

3. **Select Output Language / Chọn Ngôn Ngữ Đầu Ra**:
   - [ ] **Bilingual — EN + VI**
   - [x] **English only (Tiếng Anh)** [Default / Mặc định]
   - [ ] **Vietnamese only (Tiếng Việt)**
```
