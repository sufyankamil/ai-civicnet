#!/bin/bash
# Exports the App Store images: six 1320x2868 (6.9-inch iPhone),
# the same six at 1206x2622 (6.1/6.3-inch iPhone), six 2064x2752 (13-inch iPad)
# and six 2007x2853 (iPhone Duo, inner display).
# Also the App Store header (3840x1646) and search results (3840x2560) creative assets.
# Usage: render.sh [iphone|ipad|duo|creative]   (default: all)
cd "$(dirname "$0")" || exit 1
C="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
P=$(mktemp -d)
render() { # page width height outdir
  local i=0 name
  for name in home ai-match chat ask borrow events; do
    i=$((i+1))
    "$C" --headless=new --user-data-dir="$P" --hide-scrollbars --allow-file-access-from-files --force-device-scale-factor=1 --window-size="$2,$3" --virtual-time-budget=4000 --screenshot="$4/0$i-$name.png" "file://$PWD/$1?n=$i" 2>/dev/null
  done
}
[ "${1:-iphone}" != iphone ] || render frames.html 1320 2868 "$PWD/.."
# The 6.1/6.3-inch slot takes 1206x2622: the same images, scaled down.
[ "${1:-iphone}" != iphone ] || { mkdir -p ../iphone-6.3; for f in ../0*.png; do sips -z 2622 1206 "$f" --out "../iphone-6.3/$(basename "$f")" >/dev/null; done; }
[ "${1:-ipad}" != ipad ] || render frames-ipad.html 2064 2752 "$PWD/../ipad"
[ "${1:-duo}" != duo ] || render frames-duo.html 2007 2853 "$PWD/../iphone-duo"
[ "${1:-creative}" != creative ] || for a in header:1646 search:2560; do
  "$C" --headless=new --user-data-dir="$P" --hide-scrollbars --allow-file-access-from-files --force-device-scale-factor=1 --window-size="3840,${a#*:}" --virtual-time-budget=4000 --screenshot="$PWD/../creative/${a%:*}.png" "file://$PWD/creative.html?a=${a%:*}" 2>/dev/null
done
rm -rf "$P"
