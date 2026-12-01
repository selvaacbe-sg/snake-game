#!/usr/bin/env bash
# Regenerates every app icon from scripts/icon-template.svg.
# Needs rsvg-convert (librsvg) and ImageMagick's `convert` for favicon.ico.
set -euo pipefail
cd "$(dirname "$0")/.."
T=scripts/icon-template.svg
mk() { sed -e "s|<!--SHAPE-->|$2|" -e "s|<!--T-->|$3|" "$T" > "icons/$1.svg"; }
# "any" icon: rounded square with transparent corners
mk icon '<rect width="512" height="512" rx="112"/>' ''
# maskable / Apple: full bleed, artwork scaled into the 80% safe zone
mk maskable '<rect width="512" height="512"/>' 'translate(256 256) scale(.8) translate(-256 -256)'
for s in 192 512; do
  rsvg-convert -w $s -h $s icons/icon.svg -o icons/icon-$s.png
  rsvg-convert -w $s -h $s icons/maskable.svg -o icons/maskable-$s.png
done
rsvg-convert -w 180 -h 180 icons/maskable.svg -o icons/apple-touch-icon.png
rsvg-convert -w 32 -h 32 icons/icon.svg -o /tmp/fav32.png
rsvg-convert -w 16 -h 16 icons/icon.svg -o /tmp/fav16.png
convert /tmp/fav16.png /tmp/fav32.png favicon.ico
cp icons/icon.svg favicon.svg
echo "icons built"
