---
name: r-ui-readme
description: >-
  Writes crisp, high-signal, developer-first README.md files with a centered
  banner header, curated badges, quick-nav links, "Why <project>?", multi-path
  installation, quickstart, scannable command/API/config tables, and community
  links. Language- and framework-agnostic. Use when the user asks to write,
  redesign, polish, or scaffold a README for any repository.
---

# r-UI README

Creates clean, scannable, engineering-focused `README.md` documentation modeled on modern open-source CLI and library repositories — works for Rust, TypeScript/JS, Swift, Python, Go, or web apps.

## 1. Document Architecture

Use [readme-template.md](./references/readme-template.md) as the starting skeleton and include only the sections that genuinely fit the repo:

1. **Centered Hero Header** (`<div align="center">`):
   - Banner image (`assets/banner.svg`, `width="760"`).
   - Single punchy bold sentence explaining what it does and who it is for.
   - Focused row of `shields.io` badges (3–5 max: CI status, latest release/version, license, runtime/language version). Never add noisy filler badges.
   - Dot-separated anchor quick-nav bar (`Install • Quickstart • Commands • Config • API • Contributing`).
2. **`## Why <project>?`**
   - 4–6 concise bullets pairing a **bold lead-in** with a concrete engineering capability or pain solved (zero marketing fluff).
3. **`## Installation`**
   - Primary package manager command first (`cargo install`, `npm i`, `brew install`, `pip install`, etc.).
   - Prebuilt binaries + checksum verification (only if the repo ships release archives).
   - Library/minimal-feature snippet (only if usable as a library).
4. **`## Quickstart`**
   - Minimal 3–5 line runnable command/code block showing the fastest path to value.
5. **`## Walkthrough / Key Features`** *(optional)*
   - Show interactive wizards, terminal output snippets, or visual screenshots concisely (no giant ASCII dumps unless genuinely helpful).
6. **`## Commands` / `## API` / `## Configuration`**
   - Scannable Markdown tables (Command/Flag | Description).
   - One realistic, copy-pasteable config example (TOML / JSON / YAML) reflecting actual defaults.
7. **`## Contributing & License`**
   - Short bullet links to existing governance files (`CONTRIBUTING.md`, `AGENTS.md`, `CHANGELOG.md`, `SECURITY.md`, `LICENSE`) — only link files that actually exist.

## 2. Writing & Accuracy Rules

- **Verify every claim against the real repo**: read `Cargo.toml` / `package.json` / CLI `--help` / source files before writing version numbers, flags, rule counts, or platform lists.
- **No broken links**: check that every linked file or anchor exists.
- **Prefer tables and short code blocks** over long paragraphs.
- **Consistent tone**: direct, concrete, honest, developer-to-developer.
- **Update banner + badges together** if creating a banner with `r-ui-banner`.

## 3. Quality Checklist

- [ ] Banner renders cleanly and is referenced with a relative path (`assets/banner.svg`).
- [ ] Every install command, flag, and code snippet matches the actual codebase.
- [ ] All quick-nav `#anchor` links resolve to real headings.
- [ ] No stale counts, dead badge URLs, or missing file links.
- [ ] Scans comfortably from top to bottom in under 60 seconds.
