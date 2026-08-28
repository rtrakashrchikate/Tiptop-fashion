#!/usr/bin/env bash
# Rebuild Tip-Top-Four-Week-Footfall-Plan.pdf
#
# Fonts are pulled from npm and embedded as base64 so the PDF is self-contained
# and the Marathi renders correctly (no Devanagari font is installed by default).
set -euo pipefail
cd "$(dirname "$0")"
BUILD=$(mktemp -d)

for pkg in noto-sans-devanagari mukta bricolage-grotesque; do
  ( cd "$BUILD" && npm pack "@fontsource/$pkg" >/dev/null 2>&1 && tar xzf "fontsource-$pkg"-*.tgz && mv package "$pkg" )
done

python3 - "$BUILD" <<'PY'
import base64, os, sys
b = sys.argv[1]
specs = [
  ("Mukta", f"{b}/mukta/files/mukta-latin-{{w}}-normal.woff2", [400,600,700],
   "U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+2000-206F,U+20B9,U+2122,U+2191,U+2193,U+2212,U+2215"),
  ("Mukta", f"{b}/mukta/files/mukta-devanagari-{{w}}-normal.woff2", [400,600,700],
   "U+0900-097F,U+1CD0-1CF9,U+200C-200D,U+20A8,U+20B9,U+25CC,U+A830-A839,U+A8E0-A8FF"),
  ("Bricolage Grotesque", f"{b}/bricolage-grotesque/files/bricolage-grotesque-latin-{{w}}-normal.woff2", [700,800], None),
]
faces = []
for fam, tmpl, weights, uni in specs:
    for w in weights:
        data = base64.b64encode(open(tmpl.format(w=w), 'rb').read()).decode()
        rng = f"\n  unicode-range: {uni};" if uni else ""
        faces.append(f"@font-face {{\n  font-family: '{fam}';\n  font-style: normal;\n"
                     f"  font-weight: {w};\n  font-display: block;{rng}\n"
                     f"  src: url(data:font/woff2;base64,{data}) format('woff2');\n}}")
body = "".join(open(f"p{i}.html").read() for i in (1, 2, 3, 4))
open(f"{b}/plan.html", "w").write(
    '<!doctype html><html lang="en"><head><meta charset="utf-8">'
    '<title>Tip Top Fashion — Four Week Footfall Plan</title>'
    f'<style>{chr(10).join(faces)}</style><style>{open("style.css").read()}</style>'
    f'</head><body>{body}</body></html>')
PY

CHROME=$(ls -d /opt/pw-browsers/chromium*/chrome-linux/chrome 2>/dev/null | head -1)
: "${CHROME:=$(command -v chromium || command -v google-chrome)}"
"$CHROME" --headless --disable-gpu --no-sandbox --no-pdf-header-footer \
  --print-to-pdf="../Tip-Top-Four-Week-Footfall-Plan.pdf" \
  --virtual-time-budget=15000 "$BUILD/plan.html" 2>/dev/null

rm -rf "$BUILD"
echo "Built Tip-Top-Four-Week-Footfall-Plan.pdf"
