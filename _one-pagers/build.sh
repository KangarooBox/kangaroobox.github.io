#!/usr/bin/env bash
# Render the one-pager HTML sources in this folder to Letter-size PDFs in assets/.
#
#   _one-pagers/build.sh            # build all
#   _one-pagers/build.sh schools    # build one
#
# Jekyll ignores this folder (leading underscore), so the sources are not published.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"

declare -A outputs=(
  [general]="kangaroobox-one-pager.pdf"
  [schools]="kangaroobox-schools-one-pager.pdf"
)

chrome=""
for c in chromium chromium-browser google-chrome google-chrome-stable; do
  if command -v "$c" >/dev/null 2>&1; then chrome="$c"; break; fi
done
[[ -n "$chrome" ]] || { echo "No Chromium/Chrome found" >&2; exit 1; }

# Snap Chromium can only read and write inside its own folder, so stage there when it exists.
if [[ -d "$HOME/snap/chromium/common" ]]; then
  stage="$(mktemp -d "$HOME/snap/chromium/common/onepagers.XXXXXX")"
else
  stage="$(mktemp -d)"
fi
trap 'rm -rf "$stage"' EXIT

mkdir -p "$stage/_one-pagers" "$stage/assets/images"
cp "$repo"/_one-pagers/*.html "$stage/_one-pagers/"
cp "$repo"/assets/images/{logo,extreme-networks,aws-logo}.png "$stage/assets/images/"

names=("$@")
[[ ${#names[@]} -gt 0 ]] || names=("${!outputs[@]}")

for name in "${names[@]}"; do
  out="${outputs[$name]:-}"
  [[ -n "$out" ]] || { echo "Unknown one-pager: $name (known: ${!outputs[*]})" >&2; exit 1; }
  # --virtual-time-budget gives the Google web fonts time to load before printing.
  "$chrome" --headless --disable-gpu --virtual-time-budget=8000 --no-pdf-header-footer \
    --print-to-pdf="$stage/$out" "file://$stage/_one-pagers/$name.html" 2>/dev/null
  cp "$stage/$out" "$repo/assets/$out"
  echo "Built assets/$out"
done
