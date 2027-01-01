#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v magick >/dev/null
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p artwork sprites animations avatar wordmarks previews
# Binarize the alpha only, then trim outside transparent padding.
isolate() {
  local src=$1 crop=$2 out=$3
  magick "$src" -crop "$crop" +repage -channel A -threshold 65% +channel -background none -trim +repage PNG32:"$out"
}
palette() {
  local out=$1; shift
  local args=()
  for hex in "$@"; do args+=("xc:$hex"); done
  magick -size 1x1 "${args[@]}" +append "$out"
}
palette "$tmp/classic.png" '#1c1423' '#a34b38' '#ee7950' '#c29555' '#f4db9d' '#e45a49' '#fff0cb'
palette "$tmp/retro.png" '#1c1423' '#42283a' '#70342f' '#a34b38' '#cf6947' '#ee7950' '#805e3b' '#c29555' '#f0b872' '#f4db9d' '#a63143' '#e45a49' '#fff0cb'
palette "$tmp/arcade.png" '#1c1423' '#352234' '#563137' '#803d35' '#a34b38' '#cf6947' '#ee7950' '#f8ab68' '#63472f' '#91693f' '#c29555' '#e1a968' '#f4cb90' '#fff0cb' '#73263d' '#a63143' '#d2464a' '#ef6760'
palette "$tmp/deluxe.png" '#1c1423' '#352234' '#563137' '#803d35' '#a34b38' '#cf6947' '#ee7950' '#f8ab68' '#63472f' '#91693f' '#c29555' '#e1a968' '#f4cb90' '#fff0cb' '#73263d' '#a63143' '#d2464a' '#ef6760' '#ae7253' '#e08c54' '#ae895a' '#5f4850' '#fee0af' '#ff9070'
# Native pixel assets: no fractional alpha; explicit RGB palette.
native_fit() {
  local src=$1 size=$2 limit=$3 pal=$4 out=$5 gravity=${6:-center}
  magick "$src" -filter point -resize "${limit}x${limit}" -channel A -threshold 50% +channel -background none -gravity "$gravity" -extent "${size}x${size}" PNG32:"$tmp/r.png"
  magick "$tmp/r.png" -alpha extract -threshold 50% "$tmp/a.png"
  magick "$tmp/r.png" -alpha off +dither -remap "$pal" "$tmp/a.png" -alpha off -compose CopyOpacity -composite -background none -alpha on PNG32:"$out"
}
mono() {
  local src=$1 out=$2 threshold=${3:-47}
  magick "$src" -alpha extract -threshold 50% "$tmp/mask.png"
  magick "$src" -alpha off -colorspace gray -threshold "${threshold}%" -colorspace sRGB -fill '#f4db9d' -opaque white -fill '#1c1423' -opaque black "$tmp/mask.png" -alpha off -compose CopyOpacity -composite PNG32:"$out"
}
src=reference/isolated-colour-sheet.png
names=(classic retro arcade deluxe)
crops=(627x627+0+0 627x627+627+0 627x627+0+627 627x627+627+627)
sizes=(32 48 64 80)
for i in 0 1 2 3; do
  name=${names[$i]}; size=${sizes[$i]}
  isolate "$src" "${crops[$i]}" "artwork/frater-$name-colour.png"
  mono "artwork/frater-$name-colour.png" "artwork/frater-$name-monochrome.png" 46
  native_fit "artwork/frater-$name-colour.png" "$size" "$((size-4))" "$tmp/$name.png" "sprites/frater-$name-colour.png"
  mono "sprites/frater-$name-colour.png" "sprites/frater-$name-monochrome.png" 46
done
# Preview sheet using nearest-neighbour exact-grid enlargement.
for i in 0 1 2 3; do
  for mode in colour monochrome; do
    name=${names[$i]}; size=${sizes[$i]}
    magick "sprites/frater-$name-$mode.png" -scale "$((size*3))x$((size*3))" -background '#201c2b' -alpha remove -gravity center -extent 256x256 "$tmp/$i-$mode.png"
  done
done
magick "$tmp/0-colour.png" "$tmp/1-colour.png" "$tmp/2-colour.png" "$tmp/3-colour.png" +append "$tmp/row1.png"
magick "$tmp/0-monochrome.png" "$tmp/1-monochrome.png" "$tmp/2-monochrome.png" "$tmp/3-monochrome.png" +append "$tmp/row2.png"
magick "$tmp/row1.png" "$tmp/row2.png" -append previews/frater-native-grid.png
# Animation cell geometry: 80x80, feet aligned on y=75, every pose has same scale
# based on the idle source height (not independently enlarged). Key poses are cut
# from equal image cells; transparent margins are trimmed first.
pose_names=(idle walk-a walk-b jab victory sleep)
pose_crops=(512x512+0+0 512x512+512+0 512x512+1024+0 512x512+0+512 512x512+512+512 512x512+1024+512)
for i in 0 1 2 3 4 5; do
  isolate reference/animation-key-poses.png "${pose_crops[$i]}" "$tmp/pose-${pose_names[$i]}.png"
done
# Use common crop cell-to-sprite ratio; fix feet and cap widths.
for name in "${pose_names[@]}"; do
  magick "$tmp/pose-$name.png" -filter point -resize 15% -channel A -threshold 50% +channel -background none -gravity south -extent 80x76 -gravity north -extent 80x80 PNG32:"$tmp/pose-scaled.png"
  native_fit "$tmp/pose-scaled.png" 80 80 "$tmp/arcade.png" "$tmp/key-$name.png"
done
# A little idle bob is derived from the idle keyframe; all frame dimensions stay fixed.
magick "$tmp/key-idle.png" -background none -gravity north -splice 0x1 -crop 80x80+0+0 +repage PNG32:"$tmp/key-idle-bob.png"
magick "$tmp/key-sleep.png" -background none -gravity north -splice 0x1 -crop 80x80+0+0 +repage PNG32:"$tmp/key-sleep-bob.png"
make_row() {
  local name=$1; shift
  local frames=()
  for frame in "$@"; do frames+=("$tmp/key-$frame.png"); done
  magick "${frames[@]}" +append PNG32:"$tmp/row-$name.png"
}
make_row idle idle idle-bob idle idle-bob
make_row walk walk-a idle walk-b idle
make_row jab idle jab jab idle
make_row victory idle victory victory victory
make_row sleep sleep sleep-bob sleep sleep-bob
magick "$tmp/row-idle.png" "$tmp/row-walk.png" "$tmp/row-jab.png" "$tmp/row-victory.png" "$tmp/row-sleep.png" -append PNG32:animations/frater-arcade-colour-atlas.png
mono animations/frater-arcade-colour-atlas.png animations/frater-arcade-monochrome-atlas.png 46
# Demonstration looping preview, use integer nearest-neighbour upscale.
magick -delay 14 "$tmp/key-walk-a.png" "$tmp/key-idle.png" "$tmp/key-walk-b.png" "$tmp/key-idle.png" -scale 400% -background '#201c2b' -alpha remove -loop 0 animations/frater-arcade-walk-preview.gif
magick animations/frater-arcade-colour-atlas.png -scale 200% -background '#201c2b' -alpha remove previews/frater-animation-grid.png
# Avatar candidate: primary Arcade sprite, with comfortable circular safe margins.
magick sprites/frater-arcade-colour.png -scale 400% -background '#201c2b' -alpha remove -gravity center -extent 320x320 avatar/frater-arcade-avatar.png
magick sprites/frater-arcade-monochrome.png -scale 400% -background '#201c2b' -alpha remove -gravity center -extent 320x320 avatar/frater-monochrome-avatar.png
