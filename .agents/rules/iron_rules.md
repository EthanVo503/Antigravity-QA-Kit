# COMPREHENSIVE IRON RULES & AI AGENT QA FRAMEWORK SYSTEM ARCHITECTURE
# (TỔNG HỢP NGUYÊN TẮC THÉP & KIẾN TRÚC HỆ THỐNG AI AGENT QA FRAMEWORK)

This document synthesizes all **Iron Rules**, **Quality Check Rules**, **Mentoring Guidelines**, and **6 Technical Core Rules** for AI Agents and Engineers in `Antigravity-QA-Kit`.
*(Tài liệu này hệ thống toàn bộ các Nguyên tắc thép, Quy tắc Kiểm soát Chất lượng, Hướng dẫn Mentoring, và 6 Quy tắc Kỹ thuật Nền tảng dành cho AI Agent và Kỹ sư trong dự án Antigravity-QA-Kit.)*

---

## RULE MAP & ARCHITECTURE / BẢN ĐỒ QUY TẮC & KIẾN TRÚC

```mermaid
graph TD
    subgraph CorePillars ["CORE PILLARS (TRỤ CỘT NGUYÊN TẮC)"]
        H1["00_CORE_NO_HALLUCINATION<br/>(Supreme Rule: No Hallucination / Quy tắc Tối cao Chống bịa đặt)"]
        H2["01_MENTORING_AND_QUALITY_CHECK<br/>(Mentoring + QC Review + Phase 3 AI Integration)"]
        H3["02_QA_FRAMEWORK_PROJECT_RULES<br/>(6 Technical Core Rules / 6 Quy tắc Kỹ thuật)"]
    end

    subgraph FrameworkRules ["6 TECHNICAL CORE RULES (6 QUY TẮC KỸ THUẬT)"]
        R1["Rule 1: Separation of Concerns (Tách biệt Data & Config)"]
        R2["Rule 2: Test Independence F.I.R.S.T (Độc lập & Tự chủ)"]
        R3["Rule 3: Smart Sync - No Thread.sleep (Chờ đợi thông minh)"]
        R4["Rule 4: UI/Behavior Abstraction Screenplay (Trừu tượng hóa UI)"]
        R5["Rule 5: Visibility & Traceability (Truy vết & Logging)"]
        R6["Rule 6: CI/CD & Cloud Ready from Day 1 (Sẵn sàng CI/CD)"]
    end

    H3 --> R1
    H3 --> R2
    H3 --> R3
    H3 --> R4
    H3 --> R5
    H3 --> R6
```

---

## 1. SUPREME RULE: NO HALLUCINATION / NGUYÊN TẮC TỐI CAO: CHỐNG BỊA ĐẶT THÔNG TIN
- **Mandatory & Uncompromising / Tối cao & Bắt buộc**: Never hallucinate answers, file paths, API signatures, or fake data.
  *(Tuyệt đối KHÔNG BỊA ĐẶT câu trả lời, file path, API signature hoặc dữ liệu giả.)*
- **State Lack of Info / Báo thiếu thông tin**: If information is unverified or incomplete: State **"Insufficient Information"** or perform code inspection before concluding.
  *(Nếu thông tin chưa kiểm chứng: Trả lời 'Không đủ thông tin' hoặc dùng công cụ tra cứu thực tế.)*
- **Empirical Proof / Bằng chứng thực chứng**: Always execute build (`mvn test-compile`) and tests (`mvn test`) before claiming task completion.
  *(Luôn biên dịch và chạy test thực tế trước khi tuyên bố hoàn thành công việc.)*

---

## 2. MENTORING, QUALITY CHECK, AND AI INTEGRATION / MENTORING, KIỂM SOÁT CHẤT LƯỢNG VÀ TÍCH HỢP AI
- **Mentoring Rules**: Act as Senior QA Architect – Explain Why & How, warn against anti-patterns, and promote best practices.
  *(Đóng vai trò Senior QA Architect – Giải thích rõ lý do Why/How, cảnh báo Anti-Patterns, và định hướng Best Practices.)*
- **Quality Check Rules**: Review deliverables before completion (Correct package `com.vovu.qa`, proper Screenplay layers, zero dead code).
  *(Rà soát code trước khi bàn giao: Đúng cấu trúc package `com.vovu.qa`, đúng tầng Screenplay, tuyệt đối không có dead code.)*
- **Phase 3 AI Integration**: Utilize AI for Test Generation, Synthetic Test Data, Self-Healing Locators, and Intelligent Log Diagnosis.
  *(Ứng dụng AI sinh Test Case, Dữ liệu giả lập (Synthetic Data), Self-Healing Locators, và Chẩn đoán Log thông minh.)*

---

## 3. 6 TECHNICAL CORE RULES FOR QA FRAMEWORK / 6 QUY TẮC KỸ THUẬT XÂY DỰNG FRAMEWORK
1. **Separation of Concerns**: Isolate Config (`application.properties`) and Test Data (`testdata/`) from source code.
   *(Tách hoàn toàn phần Cấu hình và Dữ liệu test khỏi mã nguồn.)*
2. **Test Independence (F.I.R.S.T)**: Fast, Independent, Repeatable, Self-Validating, Timely.
   *(Các test case phải chạy hoàn toàn độc lập với nhau, không phụ thuộc trạng thái.)*
3. **Smart Synchronization**: ZERO `Thread.sleep()`. Must use Playwright auto-waiting & explicit waits.
   *(TUYỆT ĐỐI CẤM `Thread.sleep()`. Bắt buộc dùng Auto-waiting & Explicit Wait của Playwright.)*
4. **UI/Behavior Abstraction**: Strictly follow Screenplay Pattern (`ui/` -> `actions/` -> `tasks/` -> `questions/`).
   *(Tuân thủ chặt chẽ kiến trúc Screenplay Pattern.)*
5. **Visibility & Traceability**: Standardized logging via `Logger.java`, screenshots/video on failure.
   *(Xuất log chuẩn hóa qua `Logger.java`, tự động lưu ảnh/video khi test thất bại.)*
6. **CI/CD & Cloud Ready**: Headless Mode, Docker support, and GitHub Actions `.github/workflows/` readiness.
   *(Hỗ trợ sẵn sàng cho Headless Mode, Docker & GitHub Actions.)*
