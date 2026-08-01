# 6 TECHNICAL CORE RULES FOR QA AUTOMATION FRAMEWORK
# (6 QUY TẮC KỸ THUẬT NỀN TẢNG XÂY DỰNG QA AUTOMATION FRAMEWORK)

This document specifies the **6 Technical Core Rules** alongside code reference solutions for building and maintaining the test automation framework in `Antigravity-QA-Kit`.
*(Tài liệu này định nghĩa 6 Quy tắc kỹ thuật cốt lõi kèm theo ví dụ mã nguồn tham khảo để xây dựng và bảo trì framework tự động hóa.)*

---

## RULE 1: SEPARATION OF CONCERNS (DATA & CONFIGURATION ISOLATION)
## (QUY TẮC 1: TÁCH BIỆT DỮ LIỆU VÀ CẤU HÌNH KHỎI MÃ NGUỒN)

### ❌ Bad Pattern / Ví dụ Sai:
```java
// Hardcoded credentials and environment URL in Java class
// (Sai: Hardcode tài khoản và URL môi trường trực tiếp trong code Java)
String url = "https://staging.example.com";
String user = "admin_user";
```

### ✅ Solution Code / GIẢI PHÁP MẪU:
```properties
# src/test/resources/application.properties
app.url=https://staging.example.com
app.timeout=10000
```
```java
// Reading properties via Config reader
// (Đúng: Đọc cấu hình từ file properties qua class ConfigReader)
public class ConfigReader {
    private static Properties props = new Properties();
    static {
        try (InputStream is = ConfigReader.class.getClassLoader().getResourceAsStream("application.properties")) {
            props.load(is);
        } catch (IOException e) { throw new RuntimeException(e); }
    }
    public static String getUrl() { return props.getProperty("app.url"); }
}
```

---

## RULE 2: TEST INDEPENDENCE & AUTONOMY (F.I.R.S.T PRINCIPLE)
## (QUY TẮC 2: NGUYÊN TẮC ĐỘC LẬP VÀ TỰ CHỦ - CHUẨN F.I.R.S.T)

### ❌ Bad Pattern / Ví dụ Sai:
```java
// Test 2 depends on state created by Test 1
// (Sai: Test 2 phụ thuộc vào dữ liệu được tạo ra từ Test 1)
@Test public void test1_CreateUser() { /* Creates User A */ }
@Test public void test2_UpdateUser() { /* Assumes User A exists */ }
```

### ✅ Solution Code / GIẢI PHÁP MẪU:
```java
// Independent Test: Creates its own fixture data in setup phase
// (Đúng: Test độc lập tự tạo dữ liệu test riêng biệt trong setup phase)
@Test
public void testUpdateUser() {
    User testUser = UserFixture.createUniqueUser(); // Isolated state
    // Execute test update logic on testUser
}
```

---

## RULE 3: SMART SYNCHRONIZATION (ZERO THREAD.SLEEP)
## (QUY TẮC 3: CHỜ ĐỢI THÔNG MINH - CẤM DÙNG THREAD.SLEEP)

### ❌ Bad Pattern / Ví dụ Sai:
```java
// Fixed sleep causes flakiness & slow execution
// (Sai: Dùng sleep cứng gây chậm test và lỗi ngẫu nhiên/flaky)
Thread.sleep(5000); 
```

### ✅ Solution Code / GIẢI PHÁP MẪU:
```java
// Playwright explicit wait & auto-assertions
// (Đúng: Sử dụng explicit wait và auto-assertions của Playwright)
page.waitForURL("**/dashboard");
assertThat(page.locator("#welcome-message")).isVisible();
```

---

## RULE 4: UI AND BEHAVIOR ABSTRACTION (SCREENPLAY PATTERN)
## (QUY TẮC 4: TRỪU TƯỢNG HÓA GIAO DIỆN VÀ HÀNH VI - SCREENPLAY PATTERN)

```mermaid
graph TD
    Actor["Actor"] -->|Abilities| Ability["Abilities (e.g., BrowseTheWebWithPlaywright)"]
    Actor -->|Performs| Task["Tasks (Business Workflows)"]
    Task -->|Composed of| Action["Actions (Interaction Primitives)"]
    Action -->|Interacts with| UI["UI (Target Locators)"]
    Actor -->|Asks / Asserts| Question["Questions (State Queries)"]
```

### ✅ Solution Code / GIẢI PHÁP MẪU:
```java
// UI Locator Definition (com/vovu/qa/ui/LoginPage.java)
// (Định nghĩa UI Locator)
public class LoginPage { public static final String USERNAME = "#user"; }

// Task Execution (com/vovu/qa/screenplay/tasks/LoginToSystem.java)
// (Thực thi Task nghiệp vụ)
public class LoginToSystem {
    public static void perform(Page page, String user) {
        page.locator(LoginPage.USERNAME).fill(user);
    }
}
```

---

## RULE 5: VISIBILITY & TRACEABILITY
## (QUY TẮC 5: KHẢ NĂNG TRUY VẾT MẠNH MẼ)

### ❌ Bad Pattern / Ví dụ Sai:
```java
// Unstructured console output
// (Sai: In log ra console một cách thiếu cấu trúc)
System.out.println("Clicked button"); 
```

### ✅ Solution Code / GIẢI PHÁP MẪU:
```java
// Structured logging via Logger.java & automatic screenshot on failure
// (Đúng: Ghi log có cấu trúc qua Logger và tự động chụp ảnh màn hình khi test lỗi)
Logger.info("Executing Task: LoginToSystem for user {}", username);
if (testFailed) {
    page.screenshot(new Page.ScreenshotOptions().setPath(Paths.get("target/screenshots/fail.png")));
}
```

---

## RULE 6: CI/CD & CLOUD READY FROM DAY 1
## (QUY TẮC 6: SẴN SÀNG CI/CD & CLOUD NGAY TỪ DAY 1)

### ✅ Solution Code / GIẢI PHÁP MẪU (GitHub Actions Workflow `.github/workflows/maven.yml`):
```yaml
name: QA Automation Pipeline
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
          distribution: 'temurin'
      - name: Install Playwright Browsers
        run: mvn exec:java -e -D exec.mainClass=com.microsoft.playwright.CLI -D exec.args="install --with-deps"
      - name: Run Tests Headless
        # Must run in headless mode on CI servers
        # (Bắt buộc chạy test ở chế độ headless trên các CI server)
        run: mvn test -Dheadless=true
```
