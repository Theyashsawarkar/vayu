#!/bin/bash
# The demo music library: soft synthesized chords (made here, so no one's music), made-up titles,
# covers drawn in covers.html. One folder per album with cover.jpg, as MPD's albumart expects.
R=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
M=$R/music; mkdir -p "$M"
albums=("Vāyavya|Anila Collective" "Dhūma|Pavana Trio" "Glass at Dusk|The Graphite Hours" "Sadāgati|Pavana Trio")
tracks=("Northwest Wind|Five Breaths|Smoke Over Water" "Ash and Ember|Slow Fire" "Lit Edges|Graphite Hours|Night Glass" "Ever Moving|The Long Gust")
for i in 0 1 2 3; do
  IFS='|' read -r album artist <<<"${albums[$i]}"
  d="$M/$artist/$album"; mkdir -p "$d"
  timeout 60 chromium --headless=new --disable-gpu --hide-scrollbars --window-size=800,800 --screenshot="$d/cover.png" "file://$R/covers.html?n=$i" 2>/dev/null
  ffmpeg -v error -y -i "$d/cover.png" -q:v 3 "$d/cover.jpg" && rm "$d/cover.png"
  IFS='|' read -ra ts <<<"${tracks[$i]}"
  n=1
  for t in "${ts[@]}"; do
    # a slow pad: three detuned sines per chord, breathing in and out (about 3 to 4 minutes)
    base=$((110 + i * 18 + n * 7)); len=$((190 + n * 23 + i * 11))
    ffmpeg -v error -y -f lavfi -i "aevalsrc='0.10*sin(2*PI*${base}*t)*(0.6+0.4*sin(2*PI*0.07*t))+0.07*sin(2*PI*${base}*1.25*t+1)*(0.6+0.4*sin(2*PI*0.05*t))+0.06*sin(2*PI*${base}*1.5*t+2)*(0.6+0.4*sin(2*PI*0.09*t))|0.10*sin(2*PI*${base}*1.002*t)*(0.6+0.4*sin(2*PI*0.06*t))+0.07*sin(2*PI*${base}*1.25*t)+0.06*sin(2*PI*${base}*1.498*t)':s=48000:d=$len" \
      -c:a libopus -b:a 48k -metadata title="$t" -metadata artist="$artist" -metadata album_artist="$artist" -metadata album="$album" -metadata track="$n" -metadata date=2026 -metadata genre="Ambient" "$d/$(printf %02d $n) $t.opus"
    n=$((n + 1))
  done
done
find "$M" -type f | sort
du -sh "$M"
