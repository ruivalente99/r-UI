<div align="center">
  <img src="assets/banner.svg" alt="r-UI — Generic UI &amp; developer branding agent skills" width="760" />

  <p><strong>Modular, palette-agnostic agent skills for logos, banners, OG cards, READMEs, and social launch graphics.</strong></p>

  <p>
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT" /></a>
    <img src="https://img.shields.io/badge/skills-5_modular-22D3EE" alt="5 modular skills" />
    <img src="https://img.shields.io/badge/skills.sh-compatible-A78BFA" alt="skills.sh compatible" />
    <img src="https://img.shields.io/badge/output-SVG%20%E2%86%92%202x%20PNG-34D399" alt="SVG to 2x PNG" />
  </p>

  <p>
    <a href="#why-r-ui">Why</a> •
    <a href="#installation">Install</a> •
    <a href="#skills">Skills</a> •
    <a href="#generic-color-system">Colors</a> •
    <a href="#previews">Previews</a> •
    <a href="#usage-examples">Examples</a> •
    <a href="#license">License</a>
  </p>
</div>

---

## Why r-UI?

- **Palette-agnostic by design**: neutral dark obsidian-slate (and optional light frost-slate) surfaces paired with a 4-stop swappable accent ramp — swap colors per project without rebuilding layouts.
- **Modular & composable**: install the full suite or pick only the skill you need (`logo`, `banner`, `readme`, `social-post`, or `tokens`).
- **Self-contained vector assets**: zero external font downloads or flaky image generators — pure SVG rendered locally to sharp 2× Retina PNGs via headless Chrome/Chromium.
- **Consistent brand system across touchpoints**: your app icon, `README.md` banner, Open Graph card, and LinkedIn/X launch visual all share the exact same geometry, grids, and visual craft.
- **Language & framework agnostic**: works equally well for Rust, Swift, TypeScript, Python, Go, CLIs, libraries, and web apps.

## Installation

Install the full suite via the [Skills CLI](https://skills.sh/):

```sh
npx skills add ruivalente99/r-UI
```

Install individual skills globally (`-g`):

```sh
npx skills add ruivalente99/r-UI@r-ui-tokens -g
npx skills add ruivalente99/r-UI@r-ui-logo -g
npx skills add ruivalente99/r-UI@r-ui-banner -g
npx skills add ruivalente99/r-UI@r-ui-readme -g
npx skills add ruivalente99/r-UI@r-ui-social-post -g
```

### Manual Installation

```sh
# Project-local
cp -R skills/r-ui-* .agents/skills/

# Global
cp -R skills/r-ui-* ~/.agents/skills/
```

> **Note:** Skills that export PNGs (`r-ui-logo`, `r-ui-banner`, `r-ui-social-post`) bundle `scripts/render-svg.sh`, which uses locally installed Google Chrome or Chromium.

## Skills

| Skill | Output | Description |
| --- | --- | --- |
| [`r-ui-tokens`](skills/r-ui-tokens/SKILL.md) | Design spec | Shared dark/light neutral surfaces, typography stacks, grid rules, and 4-stop swappable accent contract |
| [`r-ui-logo`](skills/r-ui-logo/SKILL.md) | `256×256` SVG → PNG | Geometric app icons, CLI marks, and layered monograms inside a precision squircle |
| [`r-ui-banner`](skills/r-ui-banner/SKILL.md) | `840×220` & `1200×630` | Horizontal `README` hero banners and Open Graph / social preview cards |
| [`r-ui-readme`](skills/r-ui-readme/SKILL.md) | `README.md` | High-signal, developer-first README architecture, badge curation, tables, and accuracy checklist |
| [`r-ui-social-post`](skills/r-ui-social-post/SKILL.md) | `1080×1080` → `2160×2160` | `1:1` LinkedIn/X launch cards (charts, meme comparisons, 2×2 feature grids) + authentic post copy |

## Generic Color System

Every graphic separates **neutral surfaces** from a **4-stop accent ramp** (`ACCENT_LIGHT`, `ACCENT_MID`, `ACCENT_DEEP`, `ACCENT_TINT`) plus an optional `ACCENT_COUNTER` sheen:

| Palette | `ACCENT_LIGHT` | `ACCENT_MID` | `ACCENT_DEEP` | `ACCENT_TINT` | `ACCENT_COUNTER` |
| --- | --- | --- | --- | --- | --- |
| **Cyan** *(default)* | `#67E8F9` | `#22D3EE` | `#0284C7` | `#A5F3FC` | `#A78BFA` |
| **Emerald** | `#6EE7B7` | `#34D399` | `#059669` | `#A7F3D0` | `#60A5FA` |
| **Violet** | `#C4B5FD` | `#8B5CF6` | `#6366F1` | `#DDD6FE` | `#38BDF8` |
| **Flame** | `#FFD470` | `#FF8A33` | `#F04E37` | `#FDBA74` | `#60A5FA` |
| **Rose** | `#FDA4AF` | `#FB7185` | `#E11D48` | `#FECDD3` | `#818CF8` |
| **Amber** | `#FDE68A` | `#FBBF24` | `#D97706` | `#FEF3C7` | `#38BDF8` |
| **Monochrome** | `#F8FAFC` | `#CBD5E1` | `#64748B` | `#E2E8F0` | `#94A3B8` |

You can also pass any custom hex color and derive the remaining stops automatically (see [`r-ui-tokens`](skills/r-ui-tokens/SKILL.md)).

## Previews

Rendered directly from the generic starter templates in this repository:

<div align="center">
  <img src="assets/example-logo.png" alt="r-ui-logo generic starter preview" width="160" />
  <br /><br />
  <img src="assets/example-1x1.png" alt="r-ui-social-post generic 1:1 starter preview" width="480" />
</div>

## Usage Examples

- *"Use `r-ui-logo` to create a minimalist geometric icon for my CLI using an **emerald** accent."*
- *"Use `r-ui-banner` to design a `README` banner and an OG card for this repo in **violet**."*
- *"Use `r-ui-readme` to rewrite our `README.md` cleanly and verify every command against the codebase."*
- *"Use `r-ui-social-post` to create a 1:1 LinkedIn launch card with a benchmark chart and honest English copy."*

## License

Licensed under the [MIT License](LICENSE).
