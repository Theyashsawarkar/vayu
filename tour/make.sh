#!/bin/bash
# Make a scene's tour from start to finish and put it on its site:
#   make.sh <scene> [repo]     record (with retakes) -> cards -> music -> cut -> AV1 + H.264 -> thumbnail; with a repo
#                              (e.g. ~/personal/kendra), copy them to <repo>/assets/tour/ and write its chapters into site.toml
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"; SCENE=${1:?scene}; REPO=${2:-}
export SCENE; O=scenes/$SCENE/out
PY=${TOUR_PYTHON:-python3}        # needs numpy (the music); e.g. a venv's python
[ -f build/screen-mask.png ] || $PY screenmask.py
[ "${TOUR_SKIP_RECORD:-}" = 1 ] || ./record.sh "$SCENE"     # (1: a take already made, e.g. real-record.sh on the real desktop)
# the cards' backdrop: a tool's tour uses the bare wallpaper (its desktop is busy), Vayu's the first frame
if [ "$(python3 -c "import json; print(json.load(open('scenes/$SCENE/scene.json')).get('cards_on', ''))")" = wallpaper ]; then
  ffmpeg -v error -y -i M82_Galactic_Wind.jpg -vf scale=1920:1080 "$O/desk0.png"
else
  ffmpeg -v error -y -ss 0.3 -i "$O/raw.mkv" -frames:v 1 "$O/desk0.png"
fi
python3 titles.py >/dev/null
grep -q '"camera"' "scenes/$SCENE/scene.json" && $PY camera.py      # the camera: whole desktop, glide in to the panel, back out
$PY music-score.py
python3 compose.py
ffmpeg -v error -y -i "$O/tour-master.mkv" -vf format=yuv420p10le -c:v libsvtav1 -crf 36 -preset 5 -g 240 -c:a libopus -b:a 96k "$O/tour.webm" 2>/dev/null
ffmpeg -v error -y -i "$O/tour-master.mkv" -c:v libx264 -crf 24 -preset slow -profile:v high -level 4.2 -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart "$O/tour.mp4"
python3 poster.py
ls -la "$O"/tour.webm "$O"/tour.mp4 "$O"/poster.webp
[ -n "$REPO" ] && python3 publish.py "$REPO"
exit 0
