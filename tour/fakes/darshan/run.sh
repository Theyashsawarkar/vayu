#!/bin/bash
# darshan's tour: a made-up home holding only made-up documents (fakes/darshan), so its system-wide search finds nothing
# of the user's (DARSHAN_ROOTS keeps it there too). Usage: run.sh <kit dir> [file]
R=$1; H=$R/state/darshan-home; F=$R/fakes/darshan
mkdir -p "$H/.local/state/varna" "$H/.cache" "$H/.config"
cp -r "$F/Documents" "$F/Pictures" "$F/Notes" "$H/"
cp -f /home/yash/.local/state/varna/palette.json "$H/.local/state/varna/" 2>/dev/null
export HOME=$H XDG_DATA_HOME=$H/.local/share XDG_STATE_HOME=$H/.local/state XDG_CACHE_HOME=$H/.cache XDG_CONFIG_HOME=$H/.config
export DARSHAN_ROOTS=$H
cd "$H"; printf '\033[?25l'
exec darshan "${2:-$H/Documents/papers/m82-cigar-galaxy.pdf}"
