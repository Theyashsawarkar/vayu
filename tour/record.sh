#!/bin/bash
# Record a scene, and take it again (up to 3 times) when the machine was too busy to capture it live: a good take's length
# matches the scene's timeline (its last `at`), a starved one comes out short.
cd "$(dirname "$(readlink -f "$0")")"; SCENE=${1:?scene}
want=$(grep -oE '^at [0-9.]+' "scenes/$SCENE/scene.sh" | tail -1 | awk '{print $2 + 1.5}')
mkdir -p "scenes/$SCENE/out"                 # a new scene has no out/ yet (its log goes there)
for try in 1 2 3; do
  SCENE=$SCENE bash run.sh record > "scenes/$SCENE/out/rec.log" 2>&1
  got=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "scenes/$SCENE/out/raw.mkv" 2>/dev/null || echo 0)
  echo "take $try: ${got}s (want ~${want}s)"
  awk -v g="$got" -v w="$want" 'BEGIN{exit !(g > w - 1.5)}' && exit 0
  sleep 20
done
echo "every take came out short: the machine is too busy, try again later" >&2; exit 1
