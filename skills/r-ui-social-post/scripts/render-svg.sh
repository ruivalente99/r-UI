#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $(basename "$0") <input.svg> <output.png> [width=1080] [height=1080] [scale=2] [bg_hex=090d14]" >&2
  exit 1
fi

INPUT_SVG="$1"
OUTPUT_PNG="$2"
WIDTH="${3:-1080}"
HEIGHT="${4:-1080}"
SCALE="${5:-2}"
BG_HEX="${6:-090d14}"
BG_HEX="${BG_HEX#\#}"

if [ ! -f "$INPUT_SVG" ]; then
  echo "error: input SVG not found: $INPUT_SVG" >&2
  exit 1
fi

abs_path() {
  python3 -c 'import os, sys; print(os.path.abspath(sys.argv[1]))' "$1"
}

ABS_SVG="$(abs_path "$INPUT_SVG")"
ABS_PNG="$(abs_path "$OUTPUT_PNG")"
mkdir -p "$(dirname "$ABS_PNG")"

CHROME=""
for candidate in \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Chromium.app/Contents/MacOS/Chromium" \
  "google-chrome" \
  "chromium" \
  "chromium-browser"; do
  if [ -x "$candidate" ]; then
    CHROME="$candidate"
    break
  elif command -v "$candidate" >/dev/null 2>&1; then
    CHROME="$(command -v "$candidate")"
    break
  fi
done

if [ -z "$CHROME" ]; then
  echo "error: Google Chrome or Chromium is required to render SVG to PNG." >&2
  exit 1
fi

TMP_HTML="$(mktemp "${TMPDIR:-/tmp}/r-ui-render.XXXXXX.html")"
trap 'rm -f "$TMP_HTML"' EXIT

cat > "$TMP_HTML" <<EOF
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<style>
  * { margin: 0; padding: 0; border: 0; }
  html, body {
    width: ${WIDTH}px;
    height: ${HEIGHT}px;
    overflow: hidden;
    background: #${BG_HEX};
  }
  img {
    display: block;
    width: ${WIDTH}px;
    height: ${HEIGHT}px;
  }
</style>
</head>
<body>
  <img src="file://${ABS_SVG}" alt="graphic" />
</body>
</html>
EOF

"$CHROME" \
  --headless=new \
  --disable-gpu \
  --hide-scrollbars \
  --window-size="${WIDTH},${HEIGHT}" \
  --force-device-scale-factor="${SCALE}" \
  --default-background-color="${BG_HEX}" \
  --screenshot="$ABS_PNG" \
  "file://${TMP_HTML}" >/dev/null 2>&1

if [ ! -f "$ABS_PNG" ]; then
  echo "error: failed to write output PNG: $ABS_PNG" >&2
  exit 1
fi

echo "Rendered: $ABS_PNG"
if command -v sips >/dev/null 2>&1; then
  sips -g pixelWidth -g pixelHeight "$ABS_PNG" | tail -n 2
fi
