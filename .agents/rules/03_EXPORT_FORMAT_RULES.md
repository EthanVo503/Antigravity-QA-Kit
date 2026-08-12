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
- **100% Phases / Tabs (S01-S07)**: The exported HTML report MUST comprehensively include all sections from S01 to S07 (Requirements, Gap Analysis, Scenarios, Test Cases, and Test Data). **NEVER arbitrarily turn off, skip, or omit these tabs** even if you assume the user only wants the final Test Cases. The exported document must always act as a complete, full-suite artifact.

## 2. HTML EXPORT CSS & UI MANDATORY RULE / QUY TẮC BẮT BUỘC VỀ CSS & UI HTML
When exporting ANY report to `.html` format, the Agent **MUST strictly enforce** the rich UI CSS layout and Bilingual Language Switcher logic. Do not invent your own basic CSS. You MUST use the following dark-mode UI template:

```css
/* REQUIRED CSS PATTERN FOR HTML REPORTS (PROD-002 Standard) */
:root{--bg:#0d1117;--bg-card:#161b22;--bg-card2:#1c2128;--bg-hover:#21262d;--border:#30363d;--border-light:#21262d;--text-primary:#e6edf3;--text-secondary:#8b949e;--text-muted:#656d76;--accent-blue:#388bfd;--accent-purple:#a5a0ff;--accent-green:#3fb950;--accent-yellow:#d29922;--accent-orange:#f0883e;--accent-red:#f85149;--accent-teal:#39d353;--p1:#f85149;--p2:#f0883e;--p3:#d29922;--p4:#8b949e;--pass-bg:rgba(63,185,80,.12);--pass-border:rgba(63,185,80,.3);}
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Inter',sans-serif;background:var(--bg);color:var(--text-primary);min-height:100vh;line-height:1.6;}
.t-vi{display:inline;}.t-en{display:block;font-size:.88em;font-style:italic;color:var(--text-muted);margin-top:2px;border-left:2px solid var(--border);padding-left:8px;}.t-sep{display:none;}
body.mode-en .t-vi,.mode-en .t-sep{display:none;}
body.mode-en .t-en{display:block;font-style:normal;color:var(--text-primary);border-left:none;padding-left:0;margin-top:0;}
body.mode-vi .t-en,.mode-vi .t-sep{display:none;}
body.mode-bilingual .t-vi{display:inline;}body.mode-bilingual .t-en{display:block;}
.lang-bar{position:sticky;top:0;z-index:1000;background:rgba(13,17,23,.96);border-bottom:1px solid rgba(56,139,253,.25);backdrop-filter:blur(12px);display:flex;align-items:center;justify-content:space-between;padding:8px 48px;gap:16px;}
.lang-bar-label{font-size:11px;font-weight:600;letter-spacing:1px;text-transform:uppercase;color:var(--text-muted);}
.lang-btns{display:flex;gap:4px;}
.lang-btn{background:var(--bg-card2);border:1px solid var(--border);color:var(--text-secondary);font-family:'Inter',sans-serif;font-size:12px;font-weight:600;padding:5px 14px;border-radius:20px;cursor:pointer;transition:all .2s;}
.lang-btn:hover,.lang-btn.active{border-color:var(--accent-blue);color:var(--accent-blue);}
.lang-btn.active{background:linear-gradient(135deg,#388bfd22,#a5a0ff22);}
.page-header{background:linear-gradient(135deg,#0d1117 0%,#161b22 40%,#1a1f2e 100%);border-bottom:1px solid var(--border);padding:36px 48px;position:relative;overflow:hidden;}
.page-header::before{content:'';position:absolute;inset:0;background:radial-gradient(ellipse at 70% 50%,rgba(56,139,253,.08) 0%,transparent 70%);pointer-events:none;}
.story-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(165,160,255,.12);border:1px solid rgba(165,160,255,.3);color:var(--accent-purple);font-size:12px;font-weight:600;padding:4px 12px;border-radius:20px;margin-bottom:14px;}
.header-title{font-size:30px;font-weight:800;background:linear-gradient(135deg,#e6edf3,#a5a0ff);-webkit-background-clip:text;-webkit-text-fill-color:transparent;margin-bottom:8px;}
.header-subtitle{color:var(--text-secondary);font-size:14px;}
.header-meta{display:flex;gap:20px;margin-top:18px;flex-wrap:wrap;}
.header-meta-item{display:flex;align-items:center;gap:6px;font-size:12px;color:var(--text-muted);}
.header-meta-item span{color:var(--text-secondary);font-weight:500;}
.container{max-width:1400px;margin:0 auto;padding:28px 48px;}
.kpi-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(160px,1fr));gap:14px;margin-bottom:28px;}
.kpi-card{background:var(--bg-card);border:1px solid var(--border);border-radius:12px;padding:18px;border-top:3px solid var(--kpi-color,#388bfd);transition:transform .2s;}
.kpi-card:hover{transform:translateY(-2px);}
.kpi-label{font-size:11px;font-weight:600;letter-spacing:.5px;text-transform:uppercase;color:var(--text-muted);margin-bottom:8px;}
.kpi-value{font-size:28px;font-weight:800;color:var(--text-primary);}
.kpi-sub{font-size:11px;color:var(--text-muted);margin-top:4px;}
.coverage-banner{background:var(--pass-bg);border:1px solid var(--pass-border);border-radius:12px;padding:16px 22px;display:flex;align-items:center;gap:14px;margin-bottom:28px;}
.coverage-text{font-size:13px;font-weight:600;color:var(--accent-green);}
.coverage-sub{font-size:12px;color:var(--text-muted);margin-top:2px;}
.section-header{display:flex;align-items:center;gap:10px;margin-bottom:16px;margin-top:36px;padding-bottom:10px;border-bottom:1px solid var(--border);}
.section-title{font-size:16px;font-weight:700;color:var(--text-primary);}
.section-count{font-size:12px;color:var(--text-muted);background:var(--bg-card2);border:1px solid var(--border);padding:2px 8px;border-radius:10px;}
.badge{font-size:10px;font-weight:700;padding:2px 7px;border-radius:4px;white-space:nowrap;}
.badge-p1{background:rgba(248,81,73,.2);color:var(--p1);border:1px solid rgba(248,81,73,.3);}
.badge-p2{background:rgba(240,136,62,.2);color:var(--p2);border:1px solid rgba(240,136,62,.3);}
.badge-p3{background:rgba(210,153,34,.2);color:var(--p3);border:1px solid rgba(210,153,34,.3);}
.badge-p4{background:rgba(139,148,158,.2);color:var(--p4);border:1px solid rgba(139,148,158,.3);}
.badge-smoke{background:rgba(57,211,83,.15);color:var(--accent-teal);border:1px solid rgba(57,211,83,.25);}
.badge-reg{background:rgba(56,139,253,.15);color:var(--accent-blue);border:1px solid rgba(56,139,253,.25);}
.badge-sec{background:rgba(245,80,73,.15);color:#ff7b72;border:1px solid rgba(245,80,73,.25);}
.badge-assumption{background:rgba(210,153,34,.15);color:var(--accent-yellow);border:1px solid rgba(210,153,34,.25);}
.tag{display:inline-block;font-size:10px;color:var(--accent-purple);background:rgba(165,160,255,.1);border:1px solid rgba(165,160,255,.2);padding:1px 6px;border-radius:3px;margin:1px;font-family:'JetBrains Mono',monospace;}
.tc-list{display:flex;flex-direction:column;gap:10px;}
.tc-card{background:var(--bg-card);border:1px solid var(--border);border-radius:12px;overflow:hidden;transition:border-color .2s;}
.tc-card:hover{border-color:rgba(165,160,255,.4);}
.tc-card.open{border-color:rgba(165,160,255,.5);}
.tc-header{display:flex;align-items:center;gap:10px;padding:13px 18px;background:var(--bg-card2);border-bottom:1px solid var(--border);cursor:pointer;user-select:none;}
.tc-id{font-family:'JetBrains Mono',monospace;font-size:12px;font-weight:600;color:var(--accent-purple);min-width:56px;}
.tc-title{flex:1;font-size:13px;font-weight:600;color:var(--text-primary);}
.tc-badges{display:flex;gap:5px;flex-wrap:wrap;align-items:center;}
.tc-chevron{color:var(--text-muted);font-size:12px;transition:transform .2s;margin-left:auto;}
.tc-card.open .tc-chevron{transform:rotate(90deg);}
.tc-body{display:none;padding:18px;border-top:1px solid var(--border-light);}
.tc-card.open .tc-body{display:block;}
.tc-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:16px;}
.tc-field-label{font-size:10px;font-weight:600;text-transform:uppercase;letter-spacing:.5px;color:var(--text-muted);margin-bottom:6px;}
.tc-field-value{font-size:12px;color:var(--text-secondary);line-height:1.7;}
.gherkin-block{background:var(--bg);border:1px solid var(--border);border-radius:8px;padding:12px 16px;font-family:'JetBrains Mono',monospace;font-size:12px;line-height:1.8;}
.gherkin-given{color:#79c0ff;}.gherkin-when{color:#ffa657;}.gherkin-then{color:#3fb950;}.gherkin-and{color:#a5a0ff;}.gherkin-but{color:#f85149;}
.tc-touchpoints{display:flex;flex-wrap:wrap;gap:5px;margin-top:4px;}
.touchpoint{font-family:'JetBrains Mono',monospace;font-size:10px;background:rgba(165,160,255,.1);border:1px solid rgba(165,160,255,.2);color:var(--accent-purple);padding:2px 7px;border-radius:4px;}
.data-block{background:var(--bg);border:1px solid var(--border);border-radius:6px;padding:10px 14px;font-family:'JetBrains Mono',monospace;font-size:11px;color:#a5a0ff;word-break:break-all;}
.expected-block{background:rgba(63,185,80,.06);border:1px solid rgba(63,185,80,.2);border-radius:6px;padding:10px 14px;font-size:12px;color:var(--accent-green);}
.assumption-note{background:rgba(210,153,34,.08);border:1px solid rgba(210,153,34,.25);border-radius:6px;padding:8px 12px;font-size:11px;color:var(--accent-yellow);margin-top:10px;}
.table-responsive{overflow-x:auto;border-radius:10px;border:1px solid var(--border);}
.matrix-table{width:100%;border-collapse:collapse;font-size:12px;}
.matrix-table th{background:var(--bg-card2);color:var(--text-secondary);padding:10px 13px;text-align:left;border:1px solid var(--border);font-weight:600;white-space:nowrap;}
.matrix-table td{padding:9px 13px;border:1px solid var(--border);color:var(--text-secondary);vertical-align:top;}
.matrix-table tr:hover td{background:var(--bg-hover);}
.code-inline{font-family:'JetBrains Mono',monospace;font-size:10px;background:var(--bg-card2);padding:1px 5px;border-radius:3px;color:#a5a0ff;}
.tabs{display:flex;gap:4px;margin-bottom:20px;border-bottom:1px solid var(--border);padding-bottom:0;}
.tab-btn{background:none;border:none;color:var(--text-muted);font-family:'Inter',sans-serif;font-size:13px;font-weight:500;padding:10px 18px;cursor:pointer;border-bottom:2px solid transparent;transition:all .2s;margin-bottom:-1px;}
.tab-btn:hover{color:var(--text-secondary);}
.tab-btn.active{color:var(--accent-purple);border-bottom-color:var(--accent-purple);}
.tab-content{display:none;}.tab-content.active{display:block;}
.gap-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(320px,1fr));gap:12px;}
.gap-card{background:var(--bg-card);border:1px solid var(--border);border-radius:10px;padding:16px;}
.gap-id{font-family:'JetBrains Mono',monospace;font-size:11px;color:var(--accent-yellow);font-weight:600;margin-bottom:6px;}
.gap-desc{font-size:12px;color:var(--text-secondary);margin-bottom:8px;}
.footer{text-align:center;color:var(--text-muted);font-size:12px;padding:40px;border-top:1px solid var(--border);margin-top:40px;}
@media(max-width:768px){.lang-bar{padding:8px 16px;}.page-header,.container{padding:20px 16px;}.tc-grid{grid-template-columns:1fr;}.kpi-grid{grid-template-columns:repeat(2,1fr);}}
```

**Required Javascript**:
```html
<script>
function setLang(lang,btn){document.documentElement.className='mode-'+lang;document.body.className='mode-'+lang;document.querySelectorAll('.lang-btn').forEach(b=>b.classList.remove('active'));if(btn)btn.classList.add('active');}
function toggleTC(id){document.getElementById(id).classList.toggle('open');}
function switchTab(name,btn){document.querySelectorAll('.tab-content').forEach(t=>t.classList.remove('active'));document.querySelectorAll('.tab-btn').forEach(b=>b.classList.remove('active'));document.getElementById('tab-'+name).classList.add('active');if(btn)btn.classList.add('active');}
</script>
```

**UI Requirements**:
Test Cases in S06 MUST use the `<div class="tc-card">...</div>` accordion structure with `.gherkin-block` and `.tc-badges`.

## 3. SUPPORTED EXPORT FORMATS / CÁC ĐỊNH DẠNG HỖ TRỢ
- **HTML (`.html`)**: Must use the CSS above, include the Javascript Language Switcher, and wrap tables in `<div class="table-responsive">`.
- **CSV (`.csv`)**: Must use standard RFC-4180 CSV formatting. All columns must be present. Values containing commas or newlines MUST be enclosed in double quotes (`"`).
- **Excel (`.xlsx`)**: Must be a genuine XLSX workbook with all required columns and rows; do not rename a CSV file to `.xlsx`.
- **Markdown (`.md`)**: Must use standard GitHub Flavored Markdown tables.
- **JSON (`.json`)**: Must output valid, well-formed JSON arrays/objects.

## 4. S06 TEST CASE ACCORDION TEMPLATE
When generating the S06 BDD Test Cases section in HTML, you MUST abandon standard `<table>` formats and strictly use the following interactive accordion template for every test case:

```html
<div class="tc-list">
  <!-- REPEAT THIS BLOCK FOR EACH TEST CASE -->
  <div class="tc-card" id="{tc_id}">
    <div class="tc-header" onclick="toggleTC('{tc_id}')">
      <span class="tc-id">{tc_id}</span>
      <span class="tc-title">{tc_title}</span>
      <div class="tc-badges">
        <span class="badge {badge_class}">{priority}</span>
        <span class="badge badge-smoke">@Smoke</span> <!-- OR @Regression etc -->
      </div>
      <span class="tc-chevron">▶</span>
    </div>
    <div class="tc-body">
      <div class="tc-grid">
        <div>
          <div class="tc-field-label">Pre-condition</div>
          <div class="tc-field-value">{pre_condition_text}</div>
        </div>
        <div>
          <div class="tc-field-label">Notes/Technique</div>
          <div class="tc-field-value">{notes_text}</div>
        </div>
      </div>
      <div class="tc-field-label">Gherkin Steps</div>
      <div class="gherkin-block">
        <span class="gherkin-given">Given</span> {given_step}<br>
        <span class="gherkin-when">When</span> {when_step}<br>
        <span class="gherkin-then">Then</span> {then_step}
      </div>
      <div class="tc-field-label" style="margin-top:12px">Concrete Test Data</div>
      <div class="data-block">{test_data}</div>
      <div class="tc-field-label" style="margin-top:12px">Expected Result</div>
      <div class="expected-block">{expected_result}</div>
    </div>
  </div>
  <!-- END REPEAT -->
</div>
```
*Note: `{badge_class}` should map to priority (e.g., `badge-p1` for P1, `badge-p2` for P2).*
