#!/bin/bash
# nauka's tour: the tour's own Docker (dind.sh: made-up shop and blog stacks), a made-up home. Usage: nauka.sh <kit dir>
R=$1; H=$R/state/nauka-home; mkdir -p "$H/.local/state/varna" "$H/.cache" "$H/.config"
cp -f /home/yash/.local/state/varna/palette.json "$H/.local/state/varna/" 2>/dev/null
export HOME=$H XDG_STATE_HOME=$H/.local/state XDG_CACHE_HOME=$H/.cache XDG_CONFIG_HOME=$H/.config
export DOCKER_HOST=unix:///run/user/$(id -u)/vayu-dind/docker.sock DOCKER_CONFIG=$H/.docker
cd "$H"; exec nauka
