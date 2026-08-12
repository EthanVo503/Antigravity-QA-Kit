# COMPREHENSIVE IRON RULES & AI AGENT MANUAL QA SYSTEM ARCHITECTURE
# (TỔNG HỢP NGUYÊN TẮC THÉP & KIẾN TRÚC HỆ THỐNG AI AGENT MANUAL QA)

This document synthesizes all **Iron Rules**, **Quality Check Rules**, and **Mentoring Guidelines** for AI Agents and Engineers in `Antigravity-QA-Kit`.
*(Tài liệu này hệ thống toàn bộ các Nguyên tắc thép, Quy tắc Kiểm soát Chất lượng, và Hướng dẫn Mentoring dành cho AI Agent và Kỹ sư trong dự án Antigravity-QA-Kit.)*

---

## RULE MAP & ARCHITECTURE / BẢN ĐỒ QUY TẮC & KIẾN TRÚC

```mermaid
graph TD
    subgraph CorePillars ["CORE PILLARS (TRỤ CỘT NGUYÊN TẮC)"]
        H1["00_CORE_NO_HALLUCINATION<br/>(Supreme Rule: No Hallucination / Quy tắc Tối cao Chống bịa đặt)"]
        H2["01_MENTORING_AND_QUALITY_CHECK<br/>(Mentoring + QC Review)"]
    end
```

---

## 1. SUPREME RULE: NO HALLUCINATION / NGUYÊN TẮC TỐI CAO: CHỐNG BỊA ĐẶT THÔNG TIN
- **Mandatory & Uncompromising / Tối cao & Bắt buộc**: Never hallucinate answers, file paths, API signatures, or fake data.
  *(Tuyệt đối KHÔNG BỊA ĐẶT câu trả lời, file path, API signature hoặc dữ liệu giả.)*
- **State Lack of Info / Báo thiếu thông tin**: If information is unverified or incomplete: State **"Insufficient Information"** or perform code inspection before concluding.
  *(Nếu thông tin chưa kiểm chứng: Trả lời 'Không đủ thông tin' hoặc dùng công cụ tra cứu thực tế.)*

---

## 2. MENTORING AND QUALITY CHECK / MENTORING VÀ KIỂM SOÁT CHẤT LƯỢNG
- **Mentoring Rules**: Act as Senior QA Architect – Explain Why & How, warn against anti-patterns, and promote best practices.
  *(Đóng vai trò Senior QA Architect – Giải thích rõ lý do Why/How, cảnh báo Anti-Patterns, và định hướng Best Practices.)*
- **Quality Check Rules**: Review deliverables before completion (Proper formatting, accurate traceabilities, logically sound manual steps).
  *(Rà soát tài liệu trước khi bàn giao: Định dạng chuẩn xác, truy vết rõ ràng, các bước test manual hợp lý về mặt logic.)*

---

## 3. ABSOLUTE EXPORT INTEGRITY / TOÀN VẸN XUẤT DỮ LIỆU
- **100% Phase/Tab Inclusion**: When generating HTML reports, the Agent MUST include ALL phases from S01 to S07 (Requirements, Gap Analysis, Strategy, Scenarios, Test Cases, and Test Data).
  *(Khi tạo báo cáo HTML, Agent BẮT BUỘC phải bao gồm TẤT CẢ các giai đoạn từ S01 đến S07.)*
- **No Arbitrary Truncation**: Under NO circumstances should the Agent omit, hide, or "shortcut" these sections. The report must be a COMPLETE, untruncated suite.
  *(TUYỆT ĐỐI không được tự ý bỏ qua, ẩn hay rút gọn các phần này. Báo cáo phải luôn nguyên vẹn, đầy đủ.)*

---

## 4. RELATIVE PATHS ONLY / CHỈ SỬ DỤNG ĐƯỜNG DẪN TƯƠNG ĐỐI
- **No Absolute Paths**: NEVER use absolute paths (e.g., `C:\...` or `D:\...`) in any project documentation, Markdown files, rules, or configurations.
  *(Tuyệt đối KHÔNG ĐƯỢC sử dụng đường dẫn tuyệt đối trong bất kỳ tài liệu, file Markdown, file rules hay cấu hình nào.)*
- **Workspace Portability**: All paths MUST be relative to the workspace root. This ensures the project remains perfectly portable across different computers and GitHub repositories.
  *(Tất cả đường dẫn BẮT BUỘC phải là tương đối tính từ thư mục gốc của dự án. Điều này đảm bảo dự án có thể di chuyển và hoạt động trên mọi máy tính khác nhau.)*

---

## 5. TIMESTAMPED EXPORTS / ĐÍNH KÈM THỜI GIAN KHI XUẤT FILE
- **Mandatory Timestamps**: All exported artifacts (HTML, CSV, JSON, etc.) MUST include a timestamp in their filename using the format `{YYYYMMDD_HHMMSS}` (e.g., `PROD-001_S01-S07_manual-suite_20260812_222022.html`).
  *(Bắt buộc đính kèm mốc thời gian: Tất cả các file xuất ra PHẢI có mốc thời gian ở đuôi tên file theo định dạng `{YYYYMMDD_HHMMSS}`.)*
