# Visual Regression Testing and Stable UI Screenshot Diffing (Kiểm thử hồi quy giao diện và so sánh ảnh chụp UI)

> **Category / Danh mục:** Testing, Debugging & Quality | **Repository:** `vbc-official/tst-visual-regression-snapshots` | **License:** MIT

- **EN:** Detects unintended CSS, layout, typography, and responsive regressions using deterministic screenshot comparisons with Playwright, Storybook, or Chromatic across viewports.
- **VI:** **Kiểm thử hồi quy giao diện và so sánh ảnh chụp UI** - Phát hiện sai lệch CSS, bố cục, kiểu chữ và responsive ngoài ý muốn qua so sánh ảnh chụp màn hình ổn định bằng Playwright, Storybook hoặc Chromatic.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Visual Regression Testing and Stable UI Screenshot Diffing** (**Kiểm thử hồi quy giao diện và so sánh ảnh chụp UI**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Refactoring shared CSS, design tokens, layout grids, or component libraries.
- Verifying responsive breakpoints (mobile, tablet, desktop) and dark/light themes.
- Preventing subtle visual regressions (clipped text, z-index overlap, broken icons) that functional tests miss.

**Sample Prompts (EN / VI):**
- *"Use `tst-visual-regression-snapshots` to execute Visual Regression Testing and Stable UI Screenshot Diffing for my current project."*
- *"Áp dụng skill `tst-visual-regression-snapshots` (Kiểm thử hồi quy giao diện và so sánh ảnh chụp UI) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Visual Regression Testing and Stable UI Screenshot Diffing."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Visual snapshots must run in a deterministic environment (consistent OS, browser version, fonts, and DPI).
- Freeze or mask dynamic content (timestamps, avatars, animations, blinking cursors) before capturing screenshots.
- Review every visual diff consciously; never blindly run `--update-snapshots` without inspecting the pixel diff.
- Test key component states (default, hover, focus, error, empty, overflow) across representative viewports.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Target Surfaces** | Pages, routes, or Storybook stories to capture. |
| **Viewports and Themes** | Exact widths/heights (e.g., 375x812 mobile, 1440x900 desktop) and color schemes. |
| **Dynamic Elements** | Clocks, charts, videos, or random IDs that require freezing or masking. |
| **Diff Threshold** | Acceptable pixel/ratio tolerance (`maxDiffPixelRatio`) for anti-aliasing. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Target Surfaces": "<Pages, routes, or Storybook stories to capture.>",
  "Viewports and Themes": "<Exact widths/heights (e.g., 375x812 mobile, 1440>",
  "Dynamic Elements": "<Clocks, charts, videos, or random IDs that requi>",
  "Diff Threshold": "<Acceptable pixel/ratio tolerance (`maxDiffPixelR>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Stabilize the Rendering Environment
  - Pin browser version and run visual tests inside a consistent Docker container or CI image to avoid OS font-rendering diffs.
  - Wait for `document.fonts.ready` and all critical images to finish loading before taking screenshots.

### Step 2: Disable Animations and Mask Dynamic Regions
  - Pass `animations: 'disabled'` to `expect(page).toHaveScreenshot(...)` and set `reducedMotion: 'reduce'`.
  - Mask volatile regions (live timestamps, third-party embeds) using the `mask` locator option.

### Step 3: Capture Multi-Viewport and Multi-State Baselines
  - Capture desktop and mobile viewports plus critical interactive states (open modal, validation error, empty state).
  - Keep tolerances tight (e.g., `maxDiffPixelRatio: 0.01`) so real layout shifts are not hidden.

### Step 4: Inspect Diffs and Update Baselines Deliberately
  - Inspect expected, actual, and diff images for every failure before approving changes.
  - Commit updated baseline PNGs alongside the intentional UI change in the same PR.

### Step 5: Verify Repeatability in CI Container
  - Run the visual suite twice in the target Linux/Docker CI image to confirm zero flake across consecutive runs.
  - Archive diff artifacts on failure so reviewers can inspect visual changes directly in CI.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Deterministic-Render Rule: Fonts loaded + animations disabled + clock frozen before every capture.
- Environment Parity Rule: Baseline images must be generated by the same OS/container that runs CI checks.
- Zero-Blind-Update Rule: Never run `--update-snapshots` without visually reviewing each changed image.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Generating baselines on macOS and running CI on Linux, causing every text node to fail due to font hinting.
- [!] Setting `maxDiffPixelRatio` too high (e.g., 0.2), which silently ignores broken buttons or missing icons.
- [!] Taking full-page screenshots of pages with infinite scroll or sticky ads without stabilizing height.

### Verification Checklist
- [ ] Visual regression test spec with frozen animations and masked dynamic regions.
- [ ] Baseline screenshots generated in a CI-compatible environment.
- [ ] Multi-viewport coverage (desktop + mobile) for critical UI states.
- [ ] Documented command and workflow for reviewing and updating baselines.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/tst-visual-regression-snapshots.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\tst-visual-regression-snapshots` (Windows) or `~/.gemini/config/plugins/tst-visual-regression-snapshots` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/tst-visual-regression-snapshots/` into `.agents/skills/tst-visual-regression-snapshots` or `.claude/skills/tst-visual-regression-snapshots`.

### Repository Layout / Cấu trúc tệp
```text
tst-visual-regression-snapshots/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/tst-visual-regression-snapshots/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
