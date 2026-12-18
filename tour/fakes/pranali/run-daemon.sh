#!/bin/sh
# the made-up daemon, started again whenever it stops (as systemd would): the tour kills it once on camera
python3 "$(dirname "$0")/daemon.py"
while :; do printf '\n\033[38;2;243;212;127m  ↻ the daemon restarted\033[0m\n\n'; RESTART=1 python3 "$(dirname "$0")/daemon.py"; done
