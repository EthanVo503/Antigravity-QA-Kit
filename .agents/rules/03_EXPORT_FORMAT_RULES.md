# Global Rule 03: EXPORT FORMAT & DATA INTEGRITY RULES
# (Quy Tắc Toàn Cầu 03: Quy Tắc Định Dạng Xuất File & Toàn Vẹn Dữ Liệu)

This rule strictly governs how the Agent must format, generate, and export files (HTML, CSV, Excel, Markdown) to ensure 100% data integrity without any unauthorized truncation.
*(Quy tắc này quản lý nghiêm ngặt cách Agent định dạng, khởi tạo và xuất các file để đảm bảo tính toàn vẹn 100% của dữ liệu mà không được phép cắt xén.)*

---

## 1. ABSOLUTE NO-TRUNCATION RULE / LỆNH CẤM CẮT XÉN DỮ LIỆU
When generating or exporting any data matrix, test scenarios, or test cases, the Agent **MUST NOT** truncate, summarize, omit, or sample the data to "save space", "preserve token limits", or "improve readability". 
*(Khi xuất bất kỳ ma trận dữ liệu, kịch bản hoặc test case nào, Agent **TUYỆT ĐỐI KHÔNG ĐƯỢC** cắt xén, tóm tắt, bỏ bớt, hoặc lấy mẫu dữ liệu để "tiết kiệm không gian" hay "dễ đọc".)*

- **100% Rows**: If there are 24 scenarios, the exported file MUST contain exactly 24 scenarios.
- **100% Columns**: The exported file MUST contain ALL columns specified by the Skill. You cannot remove columns like "Module", "Type", or "Traceability" in HTML exports.
- **Full Detail**: Execution steps or Gherkin steps MUST be fully detailed as they were analyzed. Do not write "..." or "Same as above".

## 2. HTML EXPORT CSS & UI MANDATORY RULE / QUY TẮC BẮT BUỘC VỀ CSS & UI HTML
When exporting ANY report to `.html` format, the Agent **MUST strictly enforce** the rich UI CSS layout and Bilingual Language Switcher logic. Do not invent your own basic CSS. You MUST use the following dark-mode UI template:

```css
/* REQUIRED CSS PATTERN FOR HTML REPORTS */
:root {
  --bg: #0d1117; --bg-card: #161b22; --bg-card2: #1c2128; --bg-hover: #21262d;
  --border: #30363d; --border-light: #21262d;
  --text-primary: #e6edf3; --text-secondary: #8b949e; --text-muted: #656d76;
  --accent-blue: #388bfd; --accent-purple: #a5a0ff; --accent-green: #3fb950;
  --accent-yellow: #d29922; --accent-orange: #f0883e; --accent-red: #f85149;
  --accent-teal: #39d353;
  --p1: #f85149; --p2: #f0883e; --p3: #d29922; --p4: #8b949e;
  --pass-bg: rgba(63,185,80,.12); --pass-border: rgba(63,185,80,.3);
}
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: 'Inter', sans-serif; background: var(--bg); color: var(--text-primary); min-height: 100vh; line-height: 1.6; }

/* ===== BILINGUAL CONTENT RULES ===== */
.t-vi { display: inline; }
.t-en { display: block; font-size: .88em; font-style: italic; color: var(--text-muted); margin-top: 2px; border-left: 2px solid var(--border); padding-left: 8px; }
.t-en-inline { display: inline; font-style: italic; color: var(--text-muted); font-size: .9em; }
.t-sep { display: none; }

body.mode-vi .t-en, body.mode-vi .t-en-inline, body.mode-vi .t-sep { display: none; }
body.mode-en .t-vi, body.mode-en .t-sep { display: none; }
body.mode-en .t-en { display: block; font-style: normal; color: var(--text-primary); border-left: none; padding-left: 0; margin-top: 0; }
body.mode-en .t-en-inline { display: inline; font-style: normal; color: var(--text-primary); font-size: 1em; }
body.mode-bilingual .t-vi { display: inline; }
body.mode-bilingual .t-en { display: block; }

/* ===== UI COMPONENTS ===== */
.lang-bar { position: sticky; top: 0; z-index: 1000; background: rgba(13,17,23,.96); border-bottom: 1px solid rgba(56,139,253,.25); backdrop-filter: blur(12px); display: flex; align-items: center; justify-content: space-between; padding: 8px 48px; gap: 16px; }
.lang-bar-label { font-size: 11px; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--text-muted); display: flex; align-items: center; gap: 6px; }
.lang-btns { display: flex; gap: 4px; }
.lang-btn { background: var(--bg-card2); border: 1px solid var(--border); color: var(--text-secondary); font-family: 'Inter', sans-serif; font-size: 12px; font-weight: 600; padding: 5px 14px; border-radius: 20px; cursor: pointer; transition: all .2s; }
.lang-btn:hover, .lang-btn.active { border-color: var(--accent-blue); color: var(--accent-blue); }
.lang-btn.active { background: linear-gradient(135deg, #388bfd22, #a5a0ff22); }
.page-header { background: linear-gradient(135deg, #0d1117 0%, #161b22 40%, #1a1f2e 100%); border-bottom: 1px solid var(--border); padding: 28px 48px; position: relative; overflow: hidden; }
.header-title { font-size: 30px; font-weight: 800; background: linear-gradient(135deg, #e6edf3, #388bfd); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
.container { max-width: 1400px; margin: 0 auto; padding: 28px 48px; }
.kpi-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); gap: 14px; margin-bottom: 28px; }
.kpi-card { background: var(--bg-card); border: 1px solid var(--border); border-radius: 12px; padding: 18px; border-top: 3px solid var(--kpi-color, #388bfd); }
.coverage-banner { background: linear-gradient(135deg, rgba(63,185,80,.1), rgba(63,185,80,.05)); border: 1px solid rgba(63,185,80,.3); border-radius: 12px; padding: 18px 24px; display: flex; align-items: center; gap: 14px; margin-bottom: 28px; }
.section-header { display: flex; align-items: center; gap: 10px; margin-bottom: 16px; margin-top: 36px; }
.tc-list { display: flex; flex-direction: column; gap: 14px; }
.tc-card { background: var(--bg-card); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; }
.tc-header { display: flex; align-items: center; gap: 10px; padding: 14px 18px; background: var(--bg-card2); border-bottom: 1px solid var(--border); cursor: pointer; }
.tc-body { display: none; padding: 18px; }
.tc-card.open .tc-body { display: block; }
.badge { font-size: 10px; font-weight: 700; padding: 2px 7px; border-radius: 4px; }
.badge-p1 { background: rgba(248,81,73,.2); color: var(--p1); border: 1px solid rgba(248,81,73,.3); }
.badge-p2 { background: rgba(240,136,62,.2); color: var(--p2); border: 1px solid rgba(240,136,62,.3); }
.badge-p3 { background: rgba(210,153,34,.2); color: var(--p3); border: 1px solid rgba(210,153,34,.3); }
.matrix-table { width: 100%; border-collapse: collapse; font-size: 12px; margin-top: 8px; }
.matrix-table th { background: var(--bg-card2); color: var(--text-secondary); padding: 9px 12px; text-align: left; border: 1px solid var(--border); }
.matrix-table td { padding: 9px 12px; border: 1px solid var(--border); color: var(--text-secondary); }
```

## 3. SUPPORTED EXPORT FORMATS / CÁC ĐỊNH DẠNG HỖ TRỢ
- **HTML (`.html`)**: Must use the CSS above, include the Javascript Language Switcher, and wrap tables in `<div class="table-responsive">`.
- **CSV (`.csv`)**: Must use standard RFC-4180 CSV formatting. All columns must be present. Values containing commas or newlines MUST be enclosed in double quotes (`"`).
- **Excel (`.xlsx`)**: Must be a genuine XLSX workbook with all required columns and rows; do not rename a CSV file to `.xlsx`.
- **Markdown (`.md`)**: Must use standard GitHub Flavored Markdown tables.
- **JSON (`.json`)**: Must output valid, well-formed JSON arrays/objects.
