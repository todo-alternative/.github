#!/bin/sh
# Makes profile/apps.webp, the picture on the organization's page, from the
# screenshots in the apps' repositories, which are expected next to this one:
#
#   ./tools/make-picture.sh      # needs ImageMagick
#
# GitHub allows no styling in a README, and the screenshots are mostly white,
# so what sets them apart (the backdrop, shadows and phone's frame) is drawn here.
set -eu
cd "$(dirname "$0")/.."
windows=../windows-app/screenshots/task.png
iphone=../ios-app/screenshots/iphone/my-day.png
for f in "$windows" "$iphone"; do [ -f "$f" ] || { echo "Not found: $f" >&2; exit 1; }; done
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

convert "$windows" -resize 1360x "$work/window.png"

# The phone: the screen with round corners, on a dark body.
convert "$iphone" -resize 360x "$work/screen.png"
height=$(identify -format %h "$work/screen.png")
convert "$work/screen.png" \( -size "360x$height" xc:black -fill white -draw "roundrectangle 0,0 359,$((height - 1)) 44,44" \) \
  -alpha off -compose CopyOpacity -composite "$work/screen.png"
convert -size "384x$((height + 24))" xc:none -fill '#1b1e25' -draw "roundrectangle 0,0 383,$((height + 23)) 56,56" \
  "$work/screen.png" -geometry +12+12 -compose over -composite "$work/phone.png"

for f in window phone; do
  convert "$work/$f.png" \( +clone -background '#0b1f40' -shadow 45x22+0+14 \) +swap -background none -layers merge +repage "$work/$f-shadow.png"
done

convert -size 2000x1100 gradient:'#8fb4ea-#4a78c4' \
  \( -size 2000x1100 xc:black -fill white -draw 'roundrectangle 0,0 1999,1099 28,28' \) -alpha off -compose CopyOpacity -composite \
  -compose over \
  "$work/window-shadow.png" -gravity West -geometry +26+10 -composite \
  "$work/phone-shadow.png" -gravity East -geometry +26+10 -composite \
  -strip -define webp:method=6 -quality 90 profile/apps.webp
identify -format '%f %wx%h %B bytes\n' profile/apps.webp
