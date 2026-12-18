#!/bin/bash
# Run a command (a real-desktop take) with the other tour kits' heavy work paused: their encoders, camera renders and
# music (any process whose command line or working folder is in another kit) get SIGSTOP, every second for as long as
# the command runs, and all get SIGCONT when it ends, even on failure. A live capture of the real screen needs the whole
# machine; theirs just finish a little later.   hush.sh <command> [args]
list=$(mktemp); me=$$
freeze() {
  for p in $(pgrep -u "$(id -u)" -f 'ffmpeg|camera.py|compose.py|music-score.py|poster.py|titles.py|chromium|svt'); do
    cmd=$(tr '\0' ' ' < /proc/$p/cmdline 2>/dev/null); cwd=$(readlink /proc/$p/cwd 2>/dev/null)
    case "$cmd $cwd" in *scratchpad/kit*) kill -STOP "$p" 2>/dev/null && echo "$p" >> "$list";; esac
  done
}
( while kill -0 $me 2>/dev/null; do freeze; sleep 1; done ) & loop=$!
resume() { kill $loop 2>/dev/null; wait $loop 2>/dev/null; xargs -r kill -CONT < "$list" 2>/dev/null; rm -f "$list"; }
trap resume EXIT
freeze; sleep 1
"$@"
