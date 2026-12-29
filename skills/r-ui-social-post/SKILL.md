---
name: r-ui-social-post
description: >-
  Creates crisp 1:1 social launch cards (1080x1080 SVG rendered to 2160x2160
  PNG) plus authentic developer post copy for LinkedIn, X, or launch announcements,
  including optional benchmark or humorous meme comparison charts, 2x2 feature
  grids, and any swappable 4-stop accent palette. Use when the user asks for a
  social media post image, LinkedIn/X launch graphic, feature card, or comparison
  chart.
---

# r-UI Social Post

Designs high-contrast `1:1` social launch graphics (`1080×1080` → `2160×2160` @2×) and pairs them with concise, builder-authentic post copy for LinkedIn, X, or Product Hunt.

## 1. Visual Structure (`1080×1080` viewBox)

Start from [post-1x1-starter.svg](./references/post-1x1-starter.svg).
- **Outer padding**: `44px` left/right (content width `992px`).
- **Header (`y 52..144`)**: `92×92` squircle icon · `60px` gradient wordmark + accent dot · `18.5px` tagline · right status pill (`emerald dot + vX.Y.Z · registry`).
- **Hero Card (`y 178..648`, `rx=20`)**: glassmorphic terminal card with traffic dots, monospace filename, small tinted pill badge, and one focal centerpiece:
  - **Comparison / Benchmark Chart**: glowing hero cubic-Bézier curve + vertical area gradient vs muted dashed baseline curve, endpoint callout pills with generous padding.
  - **Meme Comparison Chart**: same clean chart geometry with playful axis labels (e.g., `MADE-UP Y AXIS ↑`, `BULLSH*TTING X AXIS →`), subtle zone watermarks, and an honest mono footnote (`*source: trust me bro (...)`). Balance arrows optically using `<tspan font-size="18" dy="1">`.
  - **Terminal / Diff Walkthrough**: clean before/after or CLI output snippet if a chart does not fit.
- **2×2 Feature Grid (`y 676..940`, gap `20px`)**: four `484×122` glass cards (`rx=16`). Each card has a `12×12` colored square (`rx=4`), `20px` bold title, and **at most 2 short lines** (`15px`) so it remains effortlessly readable on mobile feeds.
- **Footer (`y 972..1026`)**: left monospace install pill (`$ <install cmd>`) + right-aligned links (`github.com/... · registry/...`).

## 2. Generic Accent Palette

Swap `ACCENT_LIGHT`, `ACCENT_MID`, `ACCENT_DEEP`, `ACCENT_TINT`, and `ACCENT_COUNTER` in `<defs>` to match the project (defaults to neutral **Cyan** in the starter SVG):
- **Cyan**: `#67E8F9` / `#22D3EE` / `#0284C7` / `#A5F3FC` / `#A78BFA`
- **Emerald**: `#6EE7B7` / `#34D399` / `#059669` / `#A7F3D0` / `#60A5FA`
- **Violet**: `#C4B5FD` / `#8B5CF6` / `#6366F1` / `#DDD6FE` / `#38BDF8`
- **Flame**: `#FFD470` / `#FF8A33` / `#F04E37` / `#FDBA74` / `#60A5FA`
- **Rose**: `#FDA4AF` / `#FB7185` / `#E11D48` / `#FECDD3` / `#818CF8`
- **Amber**: `#FDE68A` / `#FBBF24` / `#D97706` / `#FEF3C7` / `#38BDF8`

## 3. Developer-Authentic Copywriting

When writing the accompanying post text:
- **Open with a real hook**: the annoyance, itch, or honest story that sparked the build — skip "Thrilled to announce..." and corporate buzzwords.
- **Keep paragraphs short** (1–2 lines) for feed scannability.
- **Include concrete value**: 3–5 tight bullets of what it actually solves (no vague adjectives).
- **Add personality if appropriate**: dry humor, honest disclaimers (e.g., AI-assisted build, playful chart note).
- **End cleanly**: copyable install command, direct repo/package links, light CTA (feedback / PRs), and 5–8 focused hashtags.

## 4. Workflow & Mandatory Visual QA

1. Adapt [post-1x1-starter.svg](./references/post-1x1-starter.svg) to `assets/social-post.svg` (keep fully self-contained).
2. Render 2× Retina PNG via [render-svg.sh](./scripts/render-svg.sh):
   ```sh
   <skill-dir>/scripts/render-svg.sh assets/social-post.svg assets/social-post.png 1080 1080 2 090d14
   ```
3. Visually inspect the rendered PNG via `read_file` at high resolution:
   - Check pill padding (especially status pill, chart callout pills, and install command pill).
   - Check text hierarchy, arrow alignment, and zero overlapping strokes/labels.
4. Refine SVG and re-render before returning both the final PNG/SVG paths and copy-ready post text.
