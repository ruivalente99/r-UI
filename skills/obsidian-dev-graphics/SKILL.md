---
name: obsidian-dev-graphics
description: >-
  Creates crisp, high-contrast developer-tool graphics (1:1 LinkedIn/X launch cards,
  README banners, Open Graph images, and terminal-style benchmark or meme comparison
  charts) as self-contained SVGs rendered to 2x Retina PNGs using an obsidian-slate,
  glassmorphism, precision-grid, and glowing accent design system. Use when the user
  asks for a social post image, launch visual, README banner, OG card, or dev-tool
  comparison chart matching the obsidian-slate dark aesthetic.
---

# Obsidian Dev Graphics

Design system and SVG → 2× Retina PNG workflow for sharp, modern developer-tool visuals: obsidian-slate atmosphere, subtle radial-masked precision grid, glassmorphic dark cards, glowing accent curves, and crisp system typography.

## 1. Design Tokens

### Canvas & Lighting
- **Base gradient** (top-left → bottom-right): `#141C29` → `#0D121B` (48%) → `#090D14`
- **Precision grid**: `36×36` pattern, `stroke="#94A3B8" stroke-opacity="0.08" stroke-width="1"`, masked with a soft centered radial gradient so edges fade cleanly.
- **Top hairline accent**: `3px` tall gradient fading from `0` → `0.92` around 22% → `0.5` around 55% → `0`.
- **Ambient glows** (keep subtle, layered over the grid):
  - Warm focal glow behind logo mark (top-left, `opacity 0.22 → 0.06 → 0`)
  - Warm focal glow behind hero highlight / chart peak (`opacity 0.18 → 0.05 → 0`)
  - Cool slate counterweight sheen top-right (`#60A5FA`, `opacity 0.08 → 0`)
- **Outer frame**: `1.5px` stroke `#334155` at `0.45` opacity.

### Brand Accent Ramp (Swappable per Project)
Default ramp (**Swift Orange**):
- Highlight: `#FFD470`
- Mid: `#FF8A33`
- Deep: `#F04E37` / `#E6462B`
- Tinted label text: `#FDBA74`

Swap the three ramp stops consistently across the top hairline, icon gradient, wordmark dot, hero curve/glow, active callout pill border, and CLI `$` prompt. Other pairings that work well on obsidian slate:
- **Electric Cyan**: `#67E8F9` → `#22D3EE` → `#0284C7` (label `#A5F3FC`)
- **Emerald Terminal**: `#6EE7B7` → `#34D399` → `#059669` (label `#A7F3D0`)
- **Indigo Violet**: `#C4B5FD` → `#8B5CF6` → `#6366F1` (label `#DDD6FE`)

### Surfaces, Borders & Ink
- **Glass card fill**: `#101826` (`0.88` opacity) for hero cards; `#111926` (`0.82` opacity) for secondary feature cards.
- **Card border**: gradient `#475569` (0.85) → `#273244` (0.85) → `#334155` (0.8), `1.2–1.4px`.
- **Ink scale**: Primary `#F8FAFC` / `#FFFFFF` · Secondary `#CBD5E1` · Muted `#94A3B8` · Subtle/footnotes `#64748B` / `#475569`.
- **Status dot accents**: Orange `#FF8A33` · Emerald `#34D399` · Blue `#60A5FA` · Gold `#FFD470`.
- **Font stacks** (system-native, zero external downloads):
  - Sans: `-apple-system, BlinkMacSystemFont, 'Segoe UI', Inter, Helvetica, Arial, sans-serif`
  - Mono: `ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace`

## 2. Layout Blueprints

### 1:1 Social Launch Card (`1080×1080` → `2160×2160` @2×)
Use [svg-starter-1x1.svg](./references/svg-starter-1x1.svg) as your starting point.
- Outer horizontal padding: `44px` (content width `992px`).
- **Header (`y 52..144`)**: `92×92` squircle icon mark · `60px` bold wordmark (white→`#CBD5E1` vertical gradient) + colored trailing dot · `18.5px` muted subtitle · right-side status pill (`emerald dot + vX.Y.Z · registry`).
- **Hero Card (`y 178..648`, `rx=20`)**: macOS-style traffic dots (`#475569`) + monospace filename on left, small tinted badge pill on right, interior chart / terminal comparison / code diff.
- **2×2 Feature Grid (`y 676..940`, gap `20px`)**: Four `484×122` rounded glass cards (`rx=16`). Each has a `12×12` colored square (`rx=4`), `20px` bold title, and **max 2 short lines** (`15px`) for effortless mobile readability.
- **Footer (`y 972..1026`)**: Left monospace install command pill (`$ <cmd>` with accent `$`) + right-aligned muted links separated by ` · `.

### README Banner (`840×220`, ~3.8:1)
- Single horizontal rounded card (`rx=22`) with `46px` outer margin.
- Left: `124×124` icon mark → `72px` wordmark + subtitle + 3 small rounded tag pills (`rx=12`).
- Right: Minimalist `186×124` terminal check card with green/accent status dots and skeleton bars.

### Open Graph / 16:9 Card (`1200×630`)
- Left column (`55%`): Icon mark + wordmark + concise value proposition + install pill.
- Right column (`45%`): Hero terminal/chart card scaled down with generous margin.

## 3. Hero Chart & Meme Benchmark Pattern

- Plot inside the hero card with dashed interior gridlines (`#334155`, `0.55` opacity, `dasharray="5 6"`) and `2px` `#94A3B8` axes with clean triangular arrowheads.
- **Hero curve**: Cubic Bézier with `5.5px` gradient stroke, `feGaussianBlur` (`stdDeviation="5"`) glow filter, translucent area fill fading to `0`, and glowing endpoint halo.
- **Comparison curve**: Muted `#64748B`, `3.5px` dashed (`dasharray="9 7"`), kept flatter below the hero curve.
- **Callout pills**: Always give generous horizontal padding around monospace/sans labels (calculate roughly `~9.5px/char` at `15.5px` mono or use `text-anchor="middle"` inside explicitly wide pills).
- **Optional meme flavor**: Rotated Y-axis label (`MADE-UP Y AXIS ↑`), X-axis label (`BULLSH*TTING X AXIS →`), subtle corner zone watermarks (`#475569`), and a tongue-in-cheek mono footnote (`*source: trust me bro (...)`). Use `<tspan font-size="18" dy="1">` on arrows so they balance optically with uppercase monospace text.

## 4. Workflow & Mandatory Visual QA

1. Copy or adapt [svg-starter-1x1.svg](./references/svg-starter-1x1.svg) into the project (e.g., `assets/<name>.svg`). Keep all gradients, icons, and fonts self-contained — never reference remote URLs.
2. Render to 2× Retina PNG with [render-svg.sh](./scripts/render-svg.sh):
   ```sh
   <skill-dir>/scripts/render-svg.sh \
     assets/post.svg assets/post.png 1080 1080 2
   ```
   (For a banner, pass `840 220 2`; for an OG card, pass `1200 630 2`.)
3. **Visually inspect the rendered PNG** with `read_file` (high resolution). Check:
   - Text padding inside every pill and card (zero crowding or clipping near borders).
   - No overlapping labels, curve strokes, or axis arrows.
   - Crisp legibility of secondary text and footnotes against dark surfaces.
   - Balanced whitespace and alignment across all edges.
4. Fix any SVG spacing/typography issues and re-render before returning the final asset paths.
