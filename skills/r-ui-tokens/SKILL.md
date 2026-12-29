---
name: r-ui-tokens
description: >-
  Defines the generic, palette-agnostic r-UI visual token system: obsidian-slate
  dark and frost-slate light neutral surfaces, precision radial grids, glassmorphic
  borders, system typography stacks, and a 4-stop swappable accent ramp contract
  for developer branding and graphics. Use when choosing colors, spacing, typography,
  or theme tokens for any r-UI logo, banner, OG card, social graphic, or UI mockup.
---

# r-UI Design Tokens

Palette-agnostic visual foundation for crisp, high-contrast developer graphics and documentation visuals. **Never hardcode a single brand color** — always derive visuals from the 4-stop accent contract below so every project gets its own identity.

## 1. Generic 4-Stop Accent Contract

Pick **one** primary accent ramp per project (or derive it from the user's brand hex):

| Token | Role |
| --- | --- |
| `ACCENT_LIGHT` | Top highlight, active endpoint spark, specular peak |
| `ACCENT_MID` | Primary stroke, glow core, CLI prompt `$`, icon body |
| `ACCENT_DEEP` | Lower gradient anchor, fold depth, saturated curve base |
| `ACCENT_TINT` | Soft readable label text inside dark pill badges |
| `ACCENT_COUNTER` | Subtle opposite-temperature sheen in the top-right corner (`opacity <= 0.08`) |

### Curated Starter Palettes

| Palette | `ACCENT_LIGHT` | `ACCENT_MID` | `ACCENT_DEEP` | `ACCENT_TINT` | `ACCENT_COUNTER` |
| --- | --- | --- | --- | --- | --- |
| **Cyan** *(neutral default)* | `#67E8F9` | `#22D3EE` | `#0284C7` | `#A5F3FC` | `#A78BFA` |
| **Emerald** | `#6EE7B7` | `#34D399` | `#059669` | `#A7F3D0` | `#60A5FA` |
| **Violet** | `#C4B5FD` | `#8B5CF6` | `#6366F1` | `#DDD6FE` | `#38BDF8` |
| **Flame** | `#FFD470` | `#FF8A33` | `#F04E37` | `#FDBA74` | `#60A5FA` |
| **Rose** | `#FDA4AF` | `#FB7185` | `#E11D48` | `#FECDD3` | `#818CF8` |
| **Amber** | `#FDE68A` | `#FBBF24` | `#D97706` | `#FEF3C7` | `#38BDF8` |
| **Monochrome** | `#F8FAFC` | `#CBD5E1` | `#64748B` | `#E2E8F0` | `#94A3B8` |

> **Deriving from any hex**: Keep `ACCENT_MID` as the base brand color, shift lightness **+15–20%** for `ACCENT_LIGHT`, shift **−10–15%** (and slightly warmer/deeper hue) for `ACCENT_DEEP`, and mix ~55% white with `ACCENT_MID` for `ACCENT_TINT`.

## 2. Neutral Canvas & Surfaces

### Dark Mode — Obsidian Slate *(default)*
- **Canvas gradient** (`0,0 → 100%,100%`): `#141C29` → `#0D121B` (48%) → `#090D14`
- **Hero glass card**: `#101826` (`fill-opacity="0.88"`)
- **Secondary glass card**: `#111926` (`fill-opacity="0.82"`)
- **Card border gradient**: `#475569` (0.85) → `#273244` (0.85) → `#334155` (0.80), `1.2–1.5px`
- **Divider hairline**: `#1E293B`
- **Ink scale**: Primary `#F8FAFC` / `#FFFFFF` · Secondary `#CBD5E1` · Muted `#94A3B8` · Subtle `#64748B` / `#475569`
- **Renderer bg hex**: `090d14`

### Light Mode — Frost Slate *(optional)*
- **Canvas gradient**: `#FFFFFF` → `#F8FAFC` (48%) → `#E2E8F0`
- **Glass card**: `#FFFFFF` (`fill-opacity="0.92"`)
- **Card border**: `#CBD5E1` (`1.2px`)
- **Divider hairline**: `#E2E8F0`
- **Ink scale**: Primary `#0F172A` · Secondary `#334155` · Muted `#64748B` · Subtle `#94A3B8`
- **Renderer bg hex**: `f8fafc`

### Semantic Status Dots
- OK / Live: `#34D399` · Warning / Highlight: `#FBBF24` · Info: `#60A5FA` · Critical: `#FB7185`

## 3. Atmosphere, Grid & Geometry

- **Precision grid**: `36×36` (cards/posts) or `28×28` (banners), `stroke="#94A3B8" stroke-opacity="0.08–0.09" stroke-width="1"`, masked with a centered radial gradient so edges dissolve smoothly.
- **Top hairline accent**: `2.5–3px` linear gradient across top edge fading from `0` → `0.92` (~20%) → `0.50` (~50%) → `0`.
- **Glow opacity caps**: keep ambient radial glows subtle (`0.18–0.24` peak fading to `0`) so contrast never feels muddy.
- **Border radii**: Outer banner/card `20–22px` · Squircle icon (`240/256`) `54px` · Feature cards `16px` · Pills `height/2` (`12–22px`).
- **System font stacks** (zero external network fetches):
  - Sans: `-apple-system, BlinkMacSystemFont, 'Segoe UI', Inter, Helvetica, Arial, sans-serif`
  - Mono: `ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace`

## 4. Universal Visual QA Checklist

Before delivering any rendered PNG:
1. Inspect at high resolution via `read_file`.
2. Confirm every pill and card has comfortable horizontal padding (zero text touching borders).
3. Confirm ≥36px clear breathing room between adjacent text blocks and floating cards.
4. Verify contrast of footnotes, axis labels, and muted body text.
5. Fix SVG issues and re-render until spotless.
