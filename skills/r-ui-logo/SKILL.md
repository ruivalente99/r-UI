---
name: r-ui-logo
description: >-
  Designs crisp, geometric app icons, CLI marks, and brand logos as self-contained
  256x256 SVGs (rendered to 512px/1024px PNGs) inside a precision-crafted squircle
  with layered gradients, cast fold shadow, specular edge highlight, and any
  custom accent palette. Use when the user asks to create a logo, icon, monogram,
  favicon, or brand mark for a project.
---

# r-UI Logo

Creates minimal, sharp, scalable SVG icons and monograms using the generic **r-UI** 4-stop accent contract (Cyan, Emerald, Violet, Flame, Rose, Amber, Monochrome, or any custom hex ramp).

## 1. Visual Anatomy (`256×256` viewBox)

1. **Squircle container**: `rect` at `(8, 8)`, size `240×240`, `rx="54"` with obsidian-slate (or light frost-slate) background gradient, inner `1.5px` hairline rim (`#FFFFFF` at `0.08` opacity), and metallic border gradient (`2.5–3.2px`).
2. **Atmosphere**: subtle radial ambient glow behind the mark (`opacity 0.28 → 0.08 → 0`), soft top sheen (`#FFFFFF` `0.09 → 0`), and optional radial-masked `32px` grid + 4 delicate viewfinder corner ticks (`stroke="#64748B" stroke-opacity="0.28"`).
3. **Foreground mark**: choose **one** crisp geometric concept (max 2–3 layered shapes so it stays readable at `24px` favicon size):
   - Folded monogram / ribbon letter (e.g., two overlapping strokes with a `clipPath` cast shadow at the crossing).
   - Minimal geometric glyph (chevron, prism, brackets, spark, node, wave).
   - Apply the 3-stop gradient (`ACCENT_LIGHT` → `ACCENT_MID` → `ACCENT_DEEP`), a soft `feDropShadow`, and a thin (`2–2.4px`) specular edge highlight along the leading upper edge.

## 2. Choose Your Accent Ramp

Ask or infer the project's mood/brand color and replace the `ACCENT_*` stops in `<defs>` consistently:
- **Cyan** *(neutral default)*: `#67E8F9` → `#22D3EE` → `#0284C7`
- **Emerald**: `#6EE7B7` → `#34D399` → `#059669`
- **Violet**: `#C4B5FD` → `#8B5CF6` → `#6366F1`
- **Flame**: `#FFD470` → `#FF8A33` → `#F04E37`
- **Rose**: `#FDA4AF` → `#FB7185` → `#E11D48`
- **Amber**: `#FDE68A` → `#FBBF24` → `#D97706`
- **Monochrome**: `#F8FAFC` → `#CBD5E1` → `#64748B`

## 3. Workflow

1. Start from [logo-starter.svg](./references/logo-starter.svg) and save the customized mark as `assets/icon.svg` (keep it fully self-contained, zero external URLs/fonts).
2. Render PNG preview(s) via [render-svg.sh](./scripts/render-svg.sh):
   ```sh
   <skill-dir>/scripts/render-svg.sh assets/icon.svg assets/icon.png 256 256 2 090d14
   ```
   Pass `f8fafc` as the 6th argument for light-mode backgrounds, or scale `4` for `1024×1024` app icon exports.
3. Visually inspect the rendered PNG via `read_file` at high resolution:
   - Optical centering inside the squircle (especially asymmetric letters like `r`, `V`, `P`, arrows).
   - Clean legibility at both large and small sizes.
   - Smooth gradient transitions without harsh clipping.
4. Refine coordinates and re-render if anything feels off-balance.
