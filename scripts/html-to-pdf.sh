#!/usr/bin/env sh
# Usage: html-to-pdf.sh <input.html> <output.pdf>
# Converts a self-contained HTML file to PDF using headless Chrome/Chromium/Edge. No extra installs.
set -e
IN="$1"; OUT="$2"
[ -z "$IN" ] || [ -z "$OUT" ] && { echo "usage: $0 in.html out.pdf"; exit 64; }

for b in \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
  "/Applications/Chromium.app/Contents/MacOS/Chromium" \
  google-chrome google-chrome-stable chromium chromium-browser microsoft-edge; do
  if [ -x "$b" ] || command -v "$b" >/dev/null 2>&1; then BROWSER="$b"; break; fi
done
[ -z "$BROWSER" ] && { echo "NO_BROWSER"; exit 2; }

ABS_IN="$(cd "$(dirname "$IN")" && pwd)/$(basename "$IN")"
case "$OUT" in /*) ABS_OUT="$OUT" ;; *) ABS_OUT="$(pwd)/$OUT" ;; esac
PROFILE="$(mktemp -d)"

"$BROWSER" --headless=new --disable-gpu --no-first-run --user-data-dir="$PROFILE" \
  --no-pdf-header-footer --print-to-pdf="$ABS_OUT" "file://$ABS_IN" >/dev/null 2>&1 || true
rm -rf "$PROFILE"

[ -f "$ABS_OUT" ] && echo "OK $ABS_OUT" || { echo "FAILED"; exit 1; }
