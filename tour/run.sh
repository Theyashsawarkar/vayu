#!/bin/bash
# A private runtime dir and session bus for the recording, then clean up whatever it started.
rt=/run/user/$(id -u)/vr${TOUR_SLOT:-}; mkdir -p "$rt"; chmod 700 "$rt"
XDG_RUNTIME_DIR=$rt dbus-run-session bash "$(dirname "$(readlink -f "$0")")/session.sh" "$@"
for p in $(pgrep -u "$(id -u)" -f 'sway -c|vyom daemon|waybar|kitty|wf-recorder|narada|nvim|mpd --no-daemon|nada|wl-paste'); do
  grep -qzx "XDG_RUNTIME_DIR=$rt" /proc/$p/environ 2>/dev/null && kill $p 2>/dev/null
done
# portals started on the private bus may have grabbed the real at-spi bus: reset it if so
[ -S /run/user/$(id -u)/at-spi/bus_0 ] || systemctl --user restart at-spi-dbus-bus 2>/dev/null
exit 0
