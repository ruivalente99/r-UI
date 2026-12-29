---
name: r-ui-banner
description: >-
  Creates crisp README hero banners (840x220) and Open Graph / social preview
  cards (1200x630) as self-contained SVGs rendered to 2x Retina PNGs using
  glassmorphic cards, precision grids, and any swappable 4-stop accent palette.
  Use when the user asks for a GitHub README banner, project header image,
  docs hero graphic, or Open Graph (OG) share card.
---

# r-UI Banner

Creates horizontal README hero banners (`840×220`) and Open Graph / link-preview cards (`1200×630`) that work for any language, tool, or brand palette.

## 1. Blueprints

### README Hero Banner (`840×220` viewBox)
Start from [banner-starter.svg](./references/banner-starter.svg).
- **Outer card**: rounded `rx="22"`, precision `28px` radial-masked grid, top `2.5px` accent hairline, subtle warm/accent glow left + cool counterbalance sheen right.
- **Left block (`x = 46..560`)**:
  - `124×124` squircle logo mark (reuse the project's `assets/icon.svg` paths if one exists).
  - `72px` bold wordmark (white → `#CBD5E1` gradient) + trailing accent dot (`.`).
  - Concise 1-line tagline (`17–19px`, `#94A3B8`).
  - 3 rounded metadata pills (`rx="12"`, `height="24"`).
- **Right block (`x = 604..798`)**: one modular glassmorphic widget (`194×132`, `rx="14"`) tailored to the project:
  - Terminal check list (traffic dots + colored status dots + skeleton bars)
  - Mini glowing chart / sparkline
  - Code / API snippet card
  - Color swatch / component preview
- **Breathing room rule**: always maintain **≥36px** clear horizontal gap between the end of the tagline/pills and the left edge of the right widget (`x = 604`). Shorten wording or reduce tagline font size to `16–17px` if close.

### Open Graph / 16:9 Social Preview (`1200×630` viewBox)
Start from [og-starter.svg](./references/og-starter.svg).
- **Left column (`x = 64..660`)**: `96×96` logo mark + `68px` wordmark + 2-line value prop (`24px`) + CLI install pill (`$ <cmd>`).
- **Right column (`x = 700..1136`)**: glassmorphic preview card (terminal output, code diff, mini benchmark, or feature stack).

## 2. Generic Accent Palettes

Swap `ACCENT_LIGHT`, `ACCENT_MID`, `ACCENT_DEEP`, `ACCENT_TINT`, and `ACCENT_COUNTER` consistently in `<defs>`:
- **Cyan** *(neutral default)*: `#67E8F9` / `#22D3EE` / `#0284C7` / `#A5F3FC` / `#A78BFA`
- **Emerald**: `#6EE7B7` / `#34D399` / `#059669` / `#A7F3D0` / `#60A5FA`
- **Violet**: `#C4B5FD` / `#8B5CF6` / `#6366F1` / `#DDD6FE` / `#38BDF8`
- **Flame**: `#FFD470` / `#FF8A33` / `#F04E37` / `#FDBA74` / `#60A5FA`
- **Rose**: `#FDA4AF` / `#FB7185` / `#E11D48` / `#FECDD3` / `#818CF8`
- **Amber**: `#FDE68A` / `#FBBF24` / `#D97706` / `#FEF3C7` / `#38BDF8`

## 3. Workflow & Visual QA

1. Copy the matching starter SVG into `assets/banner.svg` or `assets/og.svg` and customize text, icon mark, pills, and widget.
2. Render a 2× PNG preview via [render-svg.sh](./scripts/render-svg.sh):
   ```sh
   # README banner -> 1680x440
   <skill-dir>/scripts/render-svg.sh assets/banner.svg /tmp/banner-preview.png 840 220 2 090d14

   # Open Graph card -> 2400x1260
   <skill-dir>/scripts/render-svg.sh assets/og.svg assets/og.png 1200 630 2 090d14
   ```
3. Visually inspect the rendered PNG via `read_file` (high resolution). Check gap between tagline and right card, pill text padding, vertical centering, and border crispness. Fix and re-render until spotless.
