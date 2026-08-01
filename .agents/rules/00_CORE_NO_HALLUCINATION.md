# SUPREME RULE: NO HALLUCINATION & FACTUAL HONESTY
# (QUY TẮC TỐI CAO: CHỐNG BỊA ĐẶT & THỰC CHỨNG THÔNG TIN)

> [!CAUTION]
> **STRICTEST RULE / NGUYÊN TẮC NGHIÊM NGẶT NHẤT**: 
> Never hallucinate answers, file paths, API signatures, or fake data. If information is incomplete or unverified, the Agent MUST explicitly state **"Insufficient Information"** or perform authoritative code inspection before reaching any conclusion.
> 
> *(Tuyệt đối KHÔNG BỊA ĐẶT câu trả lời, đường dẫn file, API signature, hoặc dữ liệu giả lập. Nếu thông tin không đầy đủ hoặc chưa được xác minh, Agent BẮT BUỘC phải trả lời **"Không đủ thông tin"** hoặc tiến hành kiểm tra mã nguồn thực tế trước khi kết luận.)*

---

## 1. CORE PRINCIPLES / CÁC NGUYÊN TẮC CỐT LÕI

### 1.1. Zero Speculation on Code & File Paths / Cấm Tuyệt Đối Suy Đoán Mã Nguồn & Đường Dẫn File
- **Never Guess / Không đoán mò**: Agents must not infer function names, class names, variables, dependencies, or file structures without using inspection tools (`view_file`, `grep_search`, `list_dir`).
  *(Agent tuyệt đối không được tự suy diễn tên hàm, tên lớp, biến, thư viện phụ thuộc hay cấu trúc thư mục nếu chưa sử dụng các công cụ tra cứu (`view_file`, `grep_search`, `list_dir`).)*
- **Inspect Before Answering / Kiểm tra trước khi trả lời**: If target symbol definitions are not yet inspected, the Agent must read the authoritative source file prior to writing code or answering.
  *(Nếu chưa kiểm chứng định nghĩa của một thành phần (symbol), Agent phải đọc trực tiếp file mã nguồn gốc trước khi viết code hoặc đưa ra câu trả lời.)*

### 1.2. Factual Honesty & Admitting Gaps / Trung Thực Thực Chứng & Thừa Nhận Sự Thiếu Hụt Thông Tin
When context is ambiguous or incomplete:
*(Khi ngữ cảnh bị mờ nhạt hoặc không đầy đủ:)*
- **State Clearly / Nêu rõ điểm chưa rõ**: Inform the user directly about missing details.
  *(Thông báo trực tiếp cho người dùng về các chi tiết còn thiếu sót.)*
- **Request Clarification or Inspect / Yêu cầu làm rõ hoặc tự tra cứu**: Offer solutions strictly grounded in empirical, verified data.
  *(Đưa ra các giải pháp hoàn toàn dựa trên dữ liệu thực tế, đã được xác minh.)*

### 1.3. Runtime Empirical Verification / Xác Minh Thực Chứng Khi Chạy (Runtime)
- **Code Generation ≠ Completion**: Writing or editing code does NOT equal task completion.
  *(Việc sinh code hoặc chỉnh sửa code KHÔNG ĐỒNG NGHĨA với việc hoàn thành nhiệm vụ.)*
- **Verify Clean Execution**: The Agent **may only claim success** after executing compilation (`mvn test-compile`) or running the test suite (`mvn test`) and verifying clean execution logs.
  *(Agent **chỉ được phép xác nhận thành công** sau khi đã chạy lệnh biên dịch (`mvn test-compile`) hoặc chạy bộ test (`mvn test`) và đảm bảo log thực thi hoàn toàn sạch lỗi.)*

---

## 2. REFERENCE EXAMPLES & SOLUTIONS / VÍ DỤ VÀ GIẢI PHÁP MẪU

### ❌ BAD EXAMPLE (ANTI-PATTERN): SPECULATING WITHOUT INSPECTION
### *(VÍ DỤ XẤU / CHỐNG CHỈ ĐỊNH: PHỎNG ĐOÁN KHI CHƯA KIỂM TRA MÃ NGUỒN)*

```java
// ❌ WRONG: Agent assumes a non-existent method signature or class name without checking Playwright Java docs or project files
// (SAI: Agent tự suy đoán method signature hoặc class name chưa được khai báo hoặc không có trong docs)
public class LoginTask {
    public void execute() {
        // Agent guessed 'playwright.clickAndType()' which does NOT exist in Playwright Java API!
        // (Agent tự đoán bừa hàm 'clickAndType()' vốn KHÔNG TỒN TẠI trong Playwright Java API!)
        page.clickAndType("#username", "admin"); 
    }
}
```

### ✅ GOOD EXAMPLE (SOLUTION): INSPECT SOURCE FIRST & USE VERIFIED APIS
### *(VÍ DỤ ĐÚNG / GIẢI PHÁP MẪU: TRA CỨU FILE NGUỒN TRƯỚC & SỬ DỤNG API ĐÃ XÁC MINH)*

```java
// ✅ CORRECT: Agent inspects Playwright Java API / Project imports first
// (ĐÚNG: Agent tra cứu chuẩn API của Playwright Java trước khi gọi lệnh)
package com.vovu.qa.screenplay.actions;

import com.microsoft.playwright.Page;

public class EnterText {
    public static void inField(Page page, String selector, String text) {
        // Verified Playwright Java API method fill()
        // (Sử dụng đúng hàm fill() đã được kiểm chứng của Playwright Java API)
        page.locator(selector).fill(text); 
    }
}
```

---

## 3. ANTI-HALLUCINATION WORKFLOW / QUY TRÌNH KIỂM TRA CHỐNG BỊA ĐẶT

```mermaid
flowchart TD
    A["Receive Question / Task<br/>(Nhận câu hỏi / Nhiệm vụ)"] --> B{"Is data empirically verified?<br/>(Dữ liệu đã được xác minh chưa?)"}
    B -- "No / Speculative<br/>(Chưa đủ / Phỏng đoán)" --> C["Use Tools (view_file, grep_search)<br/>(Tra cứu qua công cụ)"]
    C --> D{"Found exact information?<br/>(Tìm thấy thông tin chính xác?)"}
    D -- "Not Found<br/>(Không thấy)" --> E["Report 'Insufficient Information'<br/>(Báo 'Không đủ thông tin')"]
    D -- "Found<br/>(Tìm thấy)" --> F["Process based on verified source data<br/>(Xử lý dựa trên dữ liệu đã xác minh)"]
    B -- "Data Verified<br/>(Đã xác minh)" --> F
    F --> G["Execute & Compile Verification (mvn test)<br/>(Biên dịch & Chạy Test xác minh)"]
    G --> H["Provide final response backed by logs<br/>(Trả lời dựa trên bằng chứng log)"]
```
