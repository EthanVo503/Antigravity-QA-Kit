---
name: qa_agent_workflow
description: Interactive human-in-the-loop workflow for dual-track QA engineering (Manual Track: Phase 1 & 2 vs Automation Track: Phase 1 to 5) with step-by-step user approvals, decision options, optional multi-format file exports (Markdown, HTML, Excel, CSV), output language selection (VI/EN/Bilingual), and post-completion workspace cleanup.
---

# HUMAN-IN-THE-LOOP QA WORKFLOW (MANUAL & AUTOMATION TRACKS)
# (QUY TRÌNH KIỂM THỬ THỦ CÔNG & TỰ ĐỘNG CÓ XÁC NHẬN TỪNG BƯỚC)

This document defines the end-to-end collaborative workflow between the **Test Architect / User** and the **AI Agent (Antigravity)** supporting both **Manual Testing** (Phase 1 & 2) and **Automation Testing** (Phase 1 to 5).
*(Tài liệu này định nghĩa luồng công việc hợp tác toàn diện hỗ trợ cả luồng **Kiểm thử Thủ công** (Giai đoạn 1 & 2) và **Kiểm thử Tự động** (Giai đoạn 1 đến 5).)*

---

## 1. SEQUENCE DIAGRAM / SƠ ĐỒ TIẾN TRÌNH LUỒNG CÔNG VIỆC

```mermaid
sequenceDiagram
    participant Architect as Test Architect / User
    participant Repo as GitHub / Local Repo
    participant Agent as AI Agent (Antigravity)
    participant CI as CI/CD Pipeline

    Note over Architect, CI: Phase 1 & 2: Requirements, Planning & Design (Giai đoạn 1 & 2)
    Architect->>Agent: 1. Provide User Story & Select Execution Track (Manual vs Automation)
    Agent-->>Architect: 2. Execute Phase 1 (S01, S02) & Phase 2 Design (S03 to S07)

    alt Manual Testing Track (Luồng Kiểm thử Thủ công - Phase 1 & 2 Only)
        Agent-->>Architect: 3. Deliver Complete Manual Test Suite (Scenarios, Test Cases, Synthetic Data)
        Note over Architect, Agent: Process Completed for Manual QA Execution (Kết thúc quy trình thủ công)
    else Automation Testing Track (Luồng Kiểm thử Tự động - Phase 1 to 5 Full End-to-End)
        Note over Architect, CI: Phase 3: Specification-Driven Development - SDD (Phát triển Code)
        Architect->>Agent: 4. Request Screenplay Code Generation (Tasks, Locators)
        Agent-->>Architect: 5. Propose Code Options & Folder Layout
        Architect->>Repo: 6. Confirm (Approve) & Run Local Verification

        Note over Architect, CI: Phase 4 & 5: CI/CD Execution & Maintenance (CI/CD & Bảo trì)
        Architect->>Repo: 7. Git Commit & Push
        Repo->>CI: 8. Trigger Automation Test Run
        alt If Test Fails (Nếu Test Thất bại)
            CI-->>Agent: 9. Send Error Log & Trace Report
            Agent-->>Architect: 10. Analyze Root Cause & Offer Fix Options
            Architect->>Repo: 11. Approve Fix & Merge
        else If Test Passes (Nếu Test Thành công)
            CI-->>Architect: 9. Deliver Green Allure/HTML Report
        end
    end
```

---

## 2. TRACK SELECTION PROTOCOL / GIAO THỨC LỰA CHỌN LUỒNG THỰC THI

> [!IMPORTANT]
> **DUAL-TRACK EXECUTION MODES / 2 PHƯƠNG THỨC THỰC THI**:
> 1. **Track 1: Manual Testing Track (Luồng Kiểm thử Thủ công)**:
>    - Executes **Phase 1 (Business Analysis: S01, S02)** and **Phase 2 (Planning & Design: S03 to S07)**.
>      *(Thực thi Giai đoạn 1 và Giai đoạn 2.)*
>    - Process ends cleanly after S07 Test Data generation. Output provides structured test plans, test scenarios, detailed BDD test cases, and synthetic test data for Manual QA execution.
>      *(Quy trình kết thúc sau khi tạo dữ liệu S07. Kết quả trả về kế hoạch, kịch bản, test case BDD chi tiết và dữ liệu test giả lập để QA test thủ công.)*
> 2. **Track 2: Automation Testing Track (Luồng Kiểm thử Tự động)**:
>    - Executes **Phase 1 & Phase 2**, and automatically continues into **Phase 3 (Java Screenplay Code Generation)**, **Phase 4 (CI/CD Integration)**, and **Phase 5 (Self-Healing Maintenance)**.
>      *(Thực thi Giai đoạn 1 & 2, sau đó tự động chuyển sang Giai đoạn 3 (Sinh Code Java Screenplay), Giai đoạn 4 (CI/CD), và Giai đoạn 5 (Tự phục hồi).)*

---

## 3. MANDATORY HUMAN-IN-THE-LOOP GATE PROTOCOL
## (QUY TẮC BẮT BUỘC: TUÂN THỦ NGHIÊM NGẶT TỪ KHI NHẬN YÊU CẦU & DỪNG LẠI LẤY XÁC NHẬN)

> [!CAUTION]
> **STRICT ADHERENCE FROM REQUIREMENT RECEIPT / TUÂN THỦ NGHIÊM NGẶT TỪ KHI NHẬN YÊU CẦU**:
> The workflow MUST be strictly followed starting from the exact moment a requirement (User Story/Jira Ticket) is received. Bypassing phases, jumping directly to code generation, or skipping the manual track steps (S01->S07) is STRICTLY FORBIDDEN unless explicitly approved by the user via the Gate options.
> *(Luồng công việc BẮT BUỘC phải được tuân thủ nghiêm ngặt ngay từ thời điểm nhận được yêu cầu (User Story/Jira Ticket). Việc đốt cháy giai đoạn, nhảy cóc sang sinh code, hoặc bỏ qua các bước phân tích/thiết kế (S01->S07) là NGHIÊM CẤM tuyệt đối trừ khi người dùng chủ động chọn bỏ qua thông qua các tùy chọn tại cổng xác nhận.)*

> [!IMPORTANT]
> **IRON PROTOCOL / QUY TẮC CỐT LÕI**:
> At EVERY step of the execution lifecycle, the AI Agent MUST:
> *(Tại MỖI bước của vòng đời thực thi, AI Agent BẮT BUỘC PHẢI:)*
> 1. **Stop execution** and wait for explicit confirmation.
>    *(Dừng thực thi và đợi người dùng xác nhận rõ ràng.)*
> 2. **Present multiple tailored options** (Option A, Option B, Option C) with pros/cons.
>    *(Đưa ra nhiều phương án lựa chọn (A, B, C) kèm ưu/nhược điểm.)*
> 3. **PROCEED ONLY WHEN** an option is explicitly selected or approved.
>    *(CHỈ TIẾP TỤC THỰC HIỆN KHI một phương án đã được chọn hoặc phê duyệt.)*

---

## 4. FILE EXPORT RULE & MULTI-FORMAT DIRECTIVES
## (QUY TẮC XUẤT FILE & NGUYÊN TẮC ĐỊNH DẠNG THEO YÊU CẦU)

> [!IMPORTANT]
> **DEFAULT FILE EXPORT RULE / QUY TẮC MẶC ĐỊNH KHÔNG XUẤT FILE**:
> - **Default Behavior / Hành Vi Mặc Định**: Output is displayed directly in the chat transcript (`No File Created`). Do NOT generate or create separate output files unless explicitly requested.
>   *(Kết quả được hiển thị trực tiếp trong khung chat. TUYỆT ĐỐI KHÔNG tự động sinh hoặc tạo các file xuất riêng biệt trừ khi được yêu cầu cụ thể.)*
> - **When Requested / Khi Được Yêu Cầu**: Format the output according to the requested file format (**Markdown, HTML, Excel, CSV, JSON**).
>   *(Định dạng kết quả theo định dạng file được yêu cầu (Markdown, HTML, Excel, CSV, JSON).)*
> - **HTML Export MUST include / Báo Cáo HTML Bắt Buộc Phải Có**: Built-in Language Switcher bar (🇻🇳 VI | 🌐 Song ngữ | 🇬🇧 EN) that switches all page text without reload. See HTML directives in each skill for implementation spec.
>   *(Thanh chuyển đổi ngôn ngữ tích hợp (VI / Song ngữ / EN) để thay đổi toàn bộ văn bản trên trang mà không cần tải lại. Xem cấu trúc HTML ở từng file kỹ năng.)*

---

## 4b. OUTPUT LANGUAGE SELECTION
## (LỰA CHỌN NGÔN NGỮ ĐẦU RA)

> [!IMPORTANT]
> **LANGUAGE SELECTION RULE / QUY TẮC CHỌN NGÔN NGỮ**: At each Human-in-the-Loop gate, the user selects the output language:
> *(Tại mỗi cổng chờ xác nhận, người dùng sẽ chọn ngôn ngữ đầu ra:)*
> - **`English (EN)`**: All output content (titles, tables, steps, expected results) in English.
>   *(Toàn bộ nội dung bằng tiếng Anh.)*
> - **`Vietnamese (VI)`**: All output content in Vietnamese.
>   *(Toàn bộ nội dung bằng tiếng Việt.)*
> - **`Bilingual (EN + VI)`** *(Default)*: Each section rendered in both languages (English first, Vietnamese below in italics).
>   *(Mặc định: Mỗi phần được hiển thị bằng cả hai ngôn ngữ - tiếng Anh trước, tiếng Việt in nghiêng bên dưới.)*
> - Language selection applies uniformly to all output formats. For HTML exports, a sticky 3-button Language Switcher is built into the page.
>   *(Lựa chọn ngôn ngữ áp dụng đồng nhất cho mọi định dạng. Báo cáo HTML sẽ có nút chuyển đổi trực tiếp trên trang.)*

---

## 5. PHASE-BY-PHASE INTERACTIVE WORKFLOW & DECISION OPTIONS
## (CHI TIẾT LUỒNG CÔNG VIỆC & BẢNG LỰA CHỌN THEO TỪNG GIAI ĐOẠN)

### PHASE 1 & 2: REQUIREMENTS, PLANNING & DESIGN (MANUAL & AUTOMATION)
### (GIAI ĐOẠN 1 & 2: YÊU CẦU, KẾ HOẠCH & THIẾT KẾ (THỦ CÔNG & TỰ ĐỘNG))

#### Step 1 & 2: Requirements Analysis & Test Plan Generation (S01, S02, S03)
- **Agent Action**: Analyzes User Story, checks `.agents/rules/`, and renders output directly in chat.
  *(Phân tích User Story, kiểm tra các bộ quy tắc trong `.agents/rules/`, và xuất kết quả trực tiếp ra chat.)*
- **Approval Gate Options presented / Lựa chọn hiển thị ở Cổng chờ**:
  - **Option A (Manual Testing Track)**: Execute Phase 1 & Phase 2 (S01 to S07) for Manual QA execution.
    *(Luồng Kiểm thử Thủ công: Chạy từ S01 đến S07 rồi dừng.)*
  - **Option B (Automation Testing Track - Recommended)**: Execute full Phase 1 to Phase 5 end-to-end pipeline.
    *(Luồng Kiểm thử Tự động (Khuyên dùng): Chạy trọn vẹn từ Giai đoạn 1 đến 5.)*
- **[GATE ACTIVE]**: Wait for track selection and scope approval before proceeding.
  *(Chờ người dùng chọn luồng và chốt phạm vi trước khi chạy tiếp.)*

#### Step 3 & 4: Test Design, Scenarios, Test Cases & Synthetic Data (S04 to S07)
- **Agent Action**: Executes S04 (Master Overview), S05 (Scenarios), S06 (BDD Test Cases), and S07 (Synthetic Data).
  *(Thực thi việc thiết kế tổng quan, kịch bản, test case BDD chi tiết và sinh dữ liệu test.)*
- **Completion Check / Kiểm tra khi Hoàn thành**:
  - *If Manual Track Selected*: Delivers complete Manual Test Suite and finishes process.
    *(Nếu chọn Luồng Thủ công: Bàn giao bộ tài liệu và kết thúc quy trình.)*
  - *If Automation Track Selected*: Prompts for Phase 3 Code Generation.
    *(Nếu chọn Luồng Tự động: Chuyển sang Giai đoạn 3 và bắt đầu sinh Code.)*

---

### PHASE 3: SPECIFICATION-DRIVEN DEVELOPMENT (AUTOMATION TRACK ONLY)
### (GIAI ĐOẠN 3: PHÁT TRIỂN DỰA TRÊN ĐẶC TẢ (CHỈ DÀNH CHO LUỒNG TỰ ĐỘNG))

#### Step 5 & 6: Java Screenplay Code Proposal (Tasks, Locators, Actions)
- **Agent Action**: Proposes Screenplay Java classes (Playwright Java) based on selected Test Plan & Test Cases.
  *(Đề xuất bộ mã nguồn Java Screenplay dựa trên Kế hoạch và Kịch bản Test đã duyệt.)*
- **Approval Gate Options presented / Lựa chọn hiển thị ở Cổng chờ**:
  - **Option A (Screenplay Pattern - Recommended)**: Separate `ui/LoginPage.java` (Locators) and `tasks/LoginToSystem.java` (Business Task).
    *(Cấu trúc Screenplay (Khuyên dùng): Tách biệt file chứa UI Locators và file chứa logic Tasks nghiệp vụ.)*
  - **Option B (Page Object Model - Alternative)**: Single Page Object class combining locators and methods.
    *(Cấu trúc POM (Thay thế): Dùng chung 1 class Page Object chứa cả locator và hàm xử lý.)*
- **[GATE ACTIVE]**: Display proposal and code diff. Wait for user confirmation before writing code.
  *(Hiển thị đề xuất code và chờ người dùng xác nhận trước khi thực sự ghi file vào dự án.)*

---

### PHASE 4 & 5: CI/CD EXECUTION & MAINTENANCE (AUTOMATION TRACK ONLY)
### (GIAI ĐOẠN 4 & 5: CI/CD & BẢO TRÌ (CHỈ DÀNH CHO LUỒNG TỰ ĐỘNG))

#### Step 10 & 11: Error Analysis & Self-Healing Fix Proposal
- **Agent Action**: Inspects stack traces and failure screenshots from CI/CD.
  *(Phân tích log lỗi (stack traces) và ảnh chụp màn hình khi test thất bại từ CI/CD.)*
- **Approval Gate Options presented / Lựa chọn hiển thị ở Cổng chờ**:
  - **Option A (Update Locator)**: Target dynamic element via new CSS/Data-TestId attribute.
    *(Cập nhật Locator: Sử dụng thuộc tính CSS/Data-TestId mới cho các phần tử động.)*
  - **Option B (Adjust Synchronization)**: Add explicit Playwright `waitForURL()` or state expectation.
    *(Điều chỉnh thời gian chờ: Thêm hàm `waitForURL()` hoặc assertion đợi trạng thái cụ thể.)*
  - **Option C (Update Test Data)**: Modify expired test data in `testdata/users.json`.
    *(Cập nhật dữ liệu test: Sửa dữ liệu bị hết hạn trong file `testdata/users.json`.)*
- **[GATE ACTIVE]**: Present root cause analysis and wait for approval before applying changes.
  *(Trình bày nguyên nhân gốc rễ và chờ duyệt trước khi áp dụng bản sửa lỗi.)*

---

## 6. POST-COMPLETION CLEANUP PROTOCOL
## (QUY TRÌNH DỌN DẸP SAU KHI HOÀN THÀNH)

> [!IMPORTANT]
> **CLEANUP RULE / QUY TẮC DỌN DẸP**: After ANY skill step completes with **Option STOP** or reaches end of track, the Agent MUST offer the Cleanup step before terminating the session.
> *(Sau BẤT KỲ bước nào kết thúc bằng **Option STOP** hoặc đi đến cuối luồng, Agent BẮT BUỘC phải đề xuất bước dọn dẹp trước khi kết thúc phiên.)*

### Cleanup Action Sequence / Trình Tự Dọn Dẹp:

1. **Agent STOPS** execution and presents final summary.
   *(Agent DỪNG thực thi và hiển thị tóm tắt cuối cùng.)*
2. **Agent OFFERS Cleanup** with the following options:
   *(Agent ĐỀ XUẤT DỌN DẸP với các lựa chọn sau:)*

   #### 🧹 Cleanup Options / Các Tùy Chọn Dọn Dẹp:
   - **Option CLEAN-SAFE (Recommended / Khuyến nghị)**:
     - **Description / Mô tả**: Safely delete all junk files — temp files, empty directories, compiled `.class` files, and old brain temp media (>3 days).
       *(Xóa toàn bộ file rác an toàn — temp files, thư mục rỗng, file `.class` và ảnh/video lưu tạm của não bộ Agent > 3 ngày.)*
     - **Command / Lệnh Agent thực thi**: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode safe -Verbose`
     - **Scope / Phạm vi**: Workspace temp files + Maven `target/` + `.tempmediaStorage` (>3 days) + browser scratchpad (>7 days).
   - **Option CLEAN-DEEP / (Dọn Sâu)**:
     - **Description / Mô tả**: Deep clean — Safe cleanup + keep only the 1 latest HTML report in `test-output/`, delete all older reports.
       *(Dọn sâu — Kế thừa dọn Safe + chỉ giữ lại 1 báo cáo HTML mới nhất trong `test-output/`, xóa các báo cáo cũ.)*
     - **Command / Lệnh Agent thực thi**: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode deep -Verbose`
     - **Scope / Phạm vi**: All Safe targets + old `test-output/` reports (keep latest per story).
   - **Option CLEAN-DRY / (Chế Độ Kiểm Tra/Xem Trước)**:
     - **Description / Mô tả**: Preview mode — Display the list of files to be deleted WITHOUT actually deleting them. Used to verify before running Safe/Deep.
       *(Chế độ xem trước — Hiển thị danh sách file sẽ bị xóa mà KHÔNG thực sự xóa. Dùng để kiểm tra trước khi chạy Safe/Deep.)*
     - **Command / Lệnh Agent thực thi**: `powershell -ExecutionPolicy Bypass -File "scripts\cleanup.ps1" -Mode dry`
   - **Option SKIP-CLEANUP / (Bỏ Qua Dọn Dẹp)**:
     - **Description / Mô tả**: Skip the cleanup step and end the session immediately.
       *(Bỏ qua bước dọn dẹp và kết thúc phiên làm việc ngay.)*
     - **Command / Lệnh Agent thực thi**: No command executed — end session. *(Không thực thi lệnh nào — kết thúc phiên.)*

3. **After Cleanup Completes / Sau Khi Dọn Dẹp Xong**: Agent displays cleanup summary (files deleted, space freed) and terminates the session cleanly.
   *(Agent hiển thị tóm tắt (số file đã xóa, dung lượng giải phóng) và kết thúc phiên làm việc.)*

### Cleanup Targets Summary / Tóm Tắt Mục Tiêu Dọn Dẹp:

| Category / Danh Mục | Target / Mục Tiêu | Safe | Deep |
|---|---|---|---|
| Temp files / File tạm | `*.tmp`, `*.temp`, `*.bak`, `*.swp`, `*.DS_Store` (workspace) | ✓ | ✓ |
| Empty dirs / Thư mục rỗng | Empty folders (excl. `.git`, `.agents`, `src`) | ✓ | ✓ |
| Java artifacts / File biên dịch | `target/` directory, `*.class` files | ✓ | ✓ |
| Brain temp media / File media não | `.tempmediaStorage` files >3 days old | ✓ | ✓ |
| Browser scratchpad / Trình duyệt tạm | `brain/*/browser/` files >7 days old | ✓ | ✓ |
| Old test reports / Báo cáo test cũ | `test-output/` older HTML reports (keep latest per story) | ✗ | ✓ |
| Non-report files / File không phải báo cáo | Non-HTML/MD/PDF files in `test-output/` | ✗ | ✓ |

> [!NOTE]
> **CLEANUP SCRIPT LOCATION / VỊ TRÍ SCRIPT DỌN DẸP**: `scripts/cleanup.ps1` in the workspace root.
> Run directly from terminal: `cd "d:\Document\AI Learning\Antigravity-QA-Kit" && .\scripts\cleanup.ps1 -Mode safe`
> *(Có thể chạy trực tiếp từ terminal bằng lệnh trên.)*
