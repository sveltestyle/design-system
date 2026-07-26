#!/usr/bin/env bash
#
# Regenerates every derived logo asset from design/logo.svg.
#
# design/logo.svg is the source of truth: the wordmark, outlined (no font
# dependency), on a canvas cropped tight to the artwork. Everything below is
# derived from it, so never edit the outputs by hand.
#
# Needs: inkscape, imagemagick.

set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="$here/logo.svg"
# SvelteKit serves static/ at the site root.
public="$here/../static"

command -v inkscape >/dev/null || { echo "inkscape not found" >&2; exit 1; }
command -v magick   >/dev/null || { echo "imagemagick not found" >&2; exit 1; }
[ -f "$src" ] || { echo "missing $src" >&2; exit 1; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# 1. Square version for the icons. The wordmark is wide, so a square canvas
#    means padding it top and bottom -- done by widening the viewBox, which
#    keeps the artwork untouched and the file resolution-independent.
python3 - "$src" "$public/favicon.svg" <<'PY'
import re, sys

src, dst = sys.argv[1], sys.argv[2]
svg = open(src).read()

m = re.search(r'viewBox="\s*([-\d.eE]+)[,\s]+([-\d.eE]+)[,\s]+([-\d.eE]+)[,\s]+([-\d.eE]+)\s*"', svg)
if not m:
    sys.exit(f"{src}: no viewBox to square off")
x, y, w, h = (float(v) for v in m.groups())

side = max(w, h)
x -= (side - w) / 2
y -= (side - h) / 2
box = f'viewBox="{x:g} {y:g} {side:g} {side:g}"'

svg = svg[: m.start()] + box + svg[m.end() :]
# width/height would otherwise keep the old wordmark aspect and squash it.
svg = re.sub(r'\swidth="[^"]*"', f' width="{side:g}"', svg, count=1)
svg = re.sub(r'\sheight="[^"]*"', f' height="{side:g}"', svg, count=1)

open(dst, "w").write(svg)
print(f"  favicon.svg   {side:g}x{side:g} square")
PY

# 2. 192px PNG, for browsers that will not take an SVG icon. Google asks for a
#    square that is a multiple of 48.
inkscape "$public/favicon.svg" -o "$public/favicon.png" -w 192 -h 192 2>/dev/null
echo "  favicon.png   192x192"

# 3. Multi-size .ico for /favicon.ico, which Google and older clients request
#    directly. Each size is rendered from the vector rather than downscaled.
for s in 16 32 48; do
  inkscape "$public/favicon.svg" -o "$tmp/ico-$s.png" -w "$s" -h "$s" 2>/dev/null
done
magick "$tmp/ico-16.png" "$tmp/ico-32.png" "$tmp/ico-48.png" "$public/favicon.ico"
echo "  favicon.ico   16, 32, 48"

# 4. The wordmark itself, used in the site header. Copied as-is: the header
#    sizes it by height, so it needs the tight canvas, not the square one.
cp "$src" "$public/logo.svg"
echo "  logo.svg      (copy of design/logo.svg)"
