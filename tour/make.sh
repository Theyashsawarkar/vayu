#!/bin/bash
# Make a scene's tour from start to finish and put it on its site:
#   make.sh <scene> [repo]     record (with retakes) -> cards -> music -> cut -> AV1 + H.264 -> thumbnail; with a repo
#                              (e.g. ~/personal/kendra), copy them to <repo>/assets/tour/ and write its chapters into site.toml
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"; SCENE=${1:?scene}; REPO=${2:-}
export SCENE; O=scenes/$SCENE/out
PY=${TOUR_PYTHON:-python3}        # needs numpy (the music); e.g. a venv's python
[ -f build/screen-mask.png ] || $PY screenmask.py
# one recording at a time on this machine (several kits may run at once): the capture holds the lock, the rest runs niced
LOCK=${TOUR_LOCK:-/run/user/$(id -u)/vayu-tour.lock}
[ "${TOUR_SKIP_RECORD:-}" = 1 ] || flock "$LOCK" ./record.sh "$SCENE"     # (1: a take already made, e.g. real-record.sh on the real desktop)
renice -n 15 $$ >/dev/null
# and one heavy step at a time (camera, compose, encodes: a compose alone can take 2-3 GB; several at once filled the
# memory and swap)
exec 9>"${TOUR_HEAVY:-/run/user/$(id -u)/vayu-tour-heavy.lock}"; flock 9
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
ffmpeg -v error -y -i "$O/tour-master.mkv" -vf format=yuv420p10le -c:v libsvtav1 -crf 36 -preset 8 -g 240 -c:a libopus -b:a 96k "$O/tour.webm" 2>/dev/null
{ ffmpeg -v error -y -vaapi_device /dev/dri/renderD128 -i "$O/tour-master.mkv" -vf format=nv12,hwupload -c:v h264_vaapi -qp 22 -profile:v high -c:a aac -b:a 128k -movflags +faststart "$O/tour.mp4" ||   # the GPU (VAAPI)
  ffmpeg -v error -y -i "$O/tour-master.mkv" -c:v libx264 -crf 24 -preset slow -profile:v high -level 4.2 -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart "$O/tour.mp4"; }                                                                                                     # else the CPU
python3 poster.py
ls -la "$O"/tour.webm "$O"/tour.mp4 "$O"/poster.webp
[ -n "$REPO" ] && python3 publish.py "$REPO"
exit 0
