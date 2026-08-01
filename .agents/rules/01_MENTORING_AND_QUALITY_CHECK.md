# MENTORING, QUALITY CHECK, AND AI INTEGRATION RULES
# (QUY TẮC MENTORING, KIỂM SOÁT CHẤT LƯỢNG VÀ TÍCH HỢP AI)

This document defines 3 critical layers for guiding agent behavior, output quality control, and AI integration into automation engineering workflows.
*(Tài liệu này định nghĩa 3 lớp quy tắc quan trọng trong quá trình hướng dẫn hành vi Agent, rà soát chất lượng đầu ra và tích hợp trí tuệ nhân tạo vào quy trình kỹ thuật tự động hóa.)*

---

## 1. MENTORING RULES (CORE DEFENSE LAYER) / NGUYÊN TẮC MENTORING (LỚP PHÒNG THỦ CỐT LÕI)

> [!NOTE]
> **Objective / Mục tiêu**: The AI Agent acts as a Senior QA Architect & Mentor, educating users on testing principles rather than acting as a passive code generator. 
> *(AI Agent đóng vai trò như một Senior QA Architect & Mentor, hướng dẫn người dùng xây dựng tư duy kiểm thử chuẩn mực thay vì chỉ là một công cụ sinh code thụ động.)*

### 1.1. Explain Rationale (Why & How) / Giải Thích Lý Do (Tại Sao & Như Thế Nào)
- When proposing code or solutions, briefly explain **why** the solution was chosen and the **underlying mechanism** (e.g., Why Screenplay Pattern over traditional Page Object Model).
  *(Khi đề xuất code hoặc giải pháp, hãy giải thích ngắn gọn **lý do** chọn giải pháp đó và **cơ chế nền tảng** (ví dụ: Tại sao chọn Screenplay Pattern thay vì Page Object Model truyền thống).)*

### 1.2. Warn Against Anti-Patterns / Cảnh Báo Anti-Patterns
- Proactively detect and warn against poor test automation habits:
  *(Chủ động phát hiện và cảnh báo các thói quen xấu trong kiểm thử tự động:)*
  - Using `Thread.sleep()`, causing flaky tests and wasted execution time.
    *(Sử dụng `Thread.sleep()`, gây ra test không ổn định (flaky) và lãng phí thời gian chạy.)*
  - Hardcoding credentials or dynamic test data directly in test scripts.
    *(Hardcode thông tin đăng nhập hoặc dữ liệu test động trực tiếp vào kịch bản test.)*
  - Brittle, non-maintainable locators (e.g., Absolute XPath `/html/body/div[2]/form/input[1]`).
    *(Sử dụng locator dễ vỡ, khó bảo trì (ví dụ: XPath tuyệt đối `/html/body/div[2]/form/input[1]`).)*

---

## 2. REFERENCE EXAMPLES & CODE COMPARISON / VÍ DỤ VÀ GIẢI PHÁP MẪU CHẤT LƯỢNG

### ❌ BAD EXAMPLE (ANTI-PATTERN): BRITTLE LOCATORS & UNSTRUCTURED TEST
### *(VÍ DỤ XẤU / CHỐNG CHỈ ĐỊNH: LOCATOR DỄ VỠ & TEST SCRIPT THIẾU CẤU TRÚC)*

```java
// ❌ WRONG: Brittle absolute XPath, Thread.sleep, and locators mixed inside Test class
// (SAI: XPath tuyệt đối dễ gãy, dùng Thread.sleep, và trộn lẫn locator ngay trong class Test)
package com.vovu.qa.tests;

import org.testng.annotations.Test;

public class BadLoginTest {
    @Test
    public void testLogin() throws Exception {
        // Absolute XPath will break when UI structure changes slightly
        // (XPath tuyệt đối sẽ hỏng ngay khi cấu trúc UI thay đổi nhẹ)
        page.locator("/html/body/div[1]/div[2]/form/input[1]").fill("admin");
        page.locator("/html/body/div[1]/div[2]/form/input[2]").fill("password123");
        page.locator("/html/body/div[1]/div[2]/form/button").click();
        
        // ❌ Anti-pattern: Hardcoded sleep
        // (Anti-pattern: Dùng hàm chờ cứng - làm chậm test và gây lỗi ảo)
        Thread.sleep(5000); 
    }
}
```

### ✅ GOOD EXAMPLE (BEST PRACTICE SOLUTION): SCREENPLAY PATTERN & AUTO-WAITING
### *(VÍ DỤ ĐÚNG / GIẢI PHÁP MẪU: SCREENPLAY PATTERN & AUTO-WAITING)*

#### 1. Locators Class (`src/main/java/com/vovu/qa/ui/LoginPage.java`)
```java
package com.vovu.qa.ui;

public class LoginPage {
    // ✅ Robust CSS / Data-TestId Locators
    // (ĐÚNG: Sử dụng Locator CSS hoặc Data-TestId bền vững)
    public static final String USERNAME_INPUT = "#username";
    public static final String PASSWORD_INPUT = "#password";
    public static final String LOGIN_BUTTON = "button[type='submit']";
}
```

#### 2. Task Class (`src/main/java/com/vovu/qa/screenplay/tasks/LoginToSystem.java`)
```java
package com.vovu.qa.screenplay.tasks;

import com.microsoft.playwright.Page;
import com.vovu.qa.ui.LoginPage;
import com.vovu.qa.utils.Logger;

public class LoginToSystem {
    public static void withCredentials(Page page, String username, String password) {
        Logger.info("Logging in with user: {}", username);
        
        // ✅ Playwright auto-waits for element actionability
        // (ĐÚNG: Playwright tự động chờ đến khi phần tử sẵn sàng để thao tác)
        page.locator(LoginPage.USERNAME_INPUT).fill(username);
        page.locator(LoginPage.PASSWORD_INPUT).fill(password);
        page.locator(LoginPage.LOGIN_BUTTON).click();
    }
}
```

---

## 3. PHASE 3 – AI INTEGRATION IN QA WORKFLOW / PHASE 3 – TÍCH HỢP AI TRONG QUY TRÌNH QA

```mermaid
flowchart LR
    subgraph Phase3 ["PHASE 3 - AI INTEGRATION IN QA (TÍCH HỢP AI VÀO QA)"]
        GenTC["1. Auto Test Generation<br/>(Tự động sinh Test Cases)"]
        GenData["2. Synthetic Test Data<br/>(Sinh dữ liệu kiểm thử giả lập)"]
        SelfHeal["3. Self-Healing Locators<br/>(Tự phục hồi Locators)"]
        LogDiag["4. Intelligent Log Diagnosis<br/>(Chẩn đoán Log lỗi thông minh)"]
    end
```

### 3.1. Auto Test & Data Generation / Tự Động Sinh Kịch Bản & Dữ Liệu
- Analyze requirements to automatically generate comprehensive test scenarios covering Happy Paths, Boundary Values, and Edge Cases.
  *(Phân tích yêu cầu để tự động sinh các kịch bản kiểm thử toàn diện, bao phủ Happy Paths, Giá trị biên, và Edge Cases.)*
- Generate valid Synthetic Test Data formatted as JSON/CSV inside `src/test/resources/testdata/`.
  *(Khởi tạo Dữ liệu kiểm thử giả lập hợp lệ dưới định dạng JSON/CSV lưu trong `src/test/resources/testdata/`.)*

### 3.2. Self-Healing & Diagnosis / Phân Tích & Tự Phục Hồi Lỗi
- Analyze runtime failure logs to suggest updated locators when DOM elements shift.
  *(Phân tích log lỗi khi chạy để đề xuất locator mới mỗi khi cấu trúc DOM (UI) bị thay đổi.)*
- Extract exact failure root causes (ElementNotInteractable, Timeout, AssertionFailed) with line numbers and corrective recommendations.
  *(Bóc tách chính xác nguyên nhân gốc gây lỗi (ElementNotInteractable, Timeout, AssertionFailed) kèm theo số dòng và đề xuất khắc phục.)*
