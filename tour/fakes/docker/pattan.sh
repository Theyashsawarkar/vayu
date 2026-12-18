#!/bin/bash
# pattan's tour: its own network and process namespaces (so only the tour's three made-up dev servers in code/ listen,
# and none of the machine's processes or tunnels show), no Docker (the tour's Docker can't be reached from in here, and
# its ports would show as not answering), a made-up home. Usage: pattan.sh <kit dir>
R=$1; F=$R/fakes/docker; H=$R/state/pattan-home; mkdir -p "$H/.local/state/varna" "$H/.cache" "$H/.config" "$H/code"
cp -f /home/yash/.local/state/varna/palette.json "$H/.local/state/varna/" 2>/dev/null
cp -r "$F/code/." "$H/code/"
export HOME=$H XDG_STATE_HOME=$H/.local/state XDG_CACHE_HOME=$H/.cache XDG_CONFIG_HOME=$H/.config
export DOCKER_HOST=unix://$H/no-docker.sock DOCKER_CONFIG=$H/.docker
exec unshare -rn --pid --fork --mount-proc --kill-child bash -c '
  ip link set lo up 2>/dev/null
  (cd ~/code/portal && exec node dev.js) &
  (cd ~/code/shop-admin && exec node server.js) &
  (cd ~/code/notes-api && exec python3 -m http.server 8000 --bind 127.0.0.1 >/dev/null 2>&1) &
  sleep 0.5; cd ~; exec pattan'
