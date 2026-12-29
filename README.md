<div align="center">
  <img src="assets/banner.svg" alt="r-UI — Obsidian-slate UI &amp; developer graphics agent skills" width="760" />

  <p><strong>Reusable agent skills for crisp, high-contrast obsidian-slate developer graphics.</strong></p>

  <p>
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT" /></a>
    <img src="https://img.shields.io/badge/skills.sh-compatible-FF8A33" alt="skills.sh compatible" />
    <img src="https://img.shields.io/badge/output-SVG%20%E2%86%92%202x%20PNG-34D399" alt="SVG to 2x PNG" />
  </p>

  <p>
    <a href="#installation">Install</a> •
    <a href="#available-skills">Skills</a> •
    <a href="#design-system">Design System</a> •
    <a href="#preview">Preview</a> •
    <a href="#license">License</a>
  </p>
</div>

---

## Installation

Install via the [Skills CLI](https://skills.sh/) (`npx skills`):

```sh
npx skills add ruivalente99/r-UI
```

Install a specific skill globally:

```sh
npx skills add ruivalente99/r-UI@obsidian-dev-graphics -g
```

### Manual Installation

Copy the skill folder directly into your workspace or global skills directory:

```sh
# Project-local
cp -R skills/obsidian-dev-graphics .agents/skills/

# Global
cp -R skills/obsidian-dev-graphics ~/.agents/skills/
```

## Available Skills

| Skill | Description |
| --- | --- |
| [`obsidian-dev-graphics`](skills/obsidian-dev-graphics/SKILL.md) | Self-contained SVG → 2× Retina PNG design system for `1:1` LinkedIn/X launch cards, `README` banners, Open Graph cards, and terminal-style benchmark/meme comparison charts. |

Each skill includes:
- `SKILL.md` — concise tokens, layout blueprints, chart patterns, and mandatory visual QA checklist.
- `scripts/render-svg.sh` — headless Chrome/Chromium renderer (`<input.svg> <output.png> [width] [height] [scale]`).
- `references/svg-starter-1x1.svg` — customizable `1080×1080` starter template.

## Design System

- **Canvas & Lighting:** obsidian-slate gradient (`#141C29` → `#0D121B` → `#090D14`), radial-masked `36px` precision grid, top `3px` accent hairline, dual warm/cool ambient glows.
- **Surfaces:** translucent glassmorphic cards (`#101826` / `#111926`) with crisp slate border gradients.
- **Swappable Accent Ramps:**
  - **Swift Orange (default):** `#FFD470` → `#FF8A33` → `#F04E37`
  - **Electric Cyan:** `#67E8F9` → `#22D3EE` → `#0284C7`
  - **Emerald Terminal:** `#6EE7B7` → `#34D399` → `#059669`
  - **Indigo Violet:** `#C4B5FD` → `#8B5CF6` → `#6366F1`
- **Blueprints:** `1:1` Social Launch Card (`1080×1080` → `2160×2160`), `README` Banner (`840×220`), and Open Graph / `16:9` Card (`1200×630`).
- **Rendering Requirement:** Google Chrome or Chromium installed locally for headless 2× Retina PNG export.

## Preview

Starter `1:1` launch card template rendered via `skills/obsidian-dev-graphics/scripts/render-svg.sh`:

<div align="center">
  <img src="assets/example-1x1.png" alt="r-UI obsidian-dev-graphics 1:1 starter preview" width="540" />
</div>

## Usage Examples

Once installed, ask your AI coding agent things like:

- *"Create a 1:1 LinkedIn launch card for my CLI tool using `obsidian-dev-graphics`."*
- *"Design a README banner matching `obsidian-dev-graphics` with an electric cyan accent."*
- *"Build a terminal-style benchmark comparison chart and render it at 2× Retina PNG."*

## License

Licensed under the [MIT License](LICENSE).
