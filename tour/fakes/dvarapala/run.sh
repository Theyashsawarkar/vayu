#!/bin/bash
# dvarapala's tour: its real approval window (the installed dialog) on a made-up request, opened straight in the tour's
# session (not through systemd), in a namespace where ekatva's socket is hidden, so nothing reaches the phone. Every
# command is "as root": nothing could run without a password, and the tour only ever denies. Usage: run.sh
rid=tour-$(date +%s); base=$XDG_RUNTIME_DIR/dvarapala; mkdir -p -m 700 "$base/$rid" "$base/cache"
cat > "$base/$rid/request.json" <<JSON
{"id": "$rid", "requester": "Claude Code", "reason": "Set up Docker for the shop project, as you asked.",
 "secrets": [], "commands": [
  {"cmd": "pacman -S --needed --noconfirm docker docker-compose", "why": "Install Docker and Compose", "as": "root"},
  {"cmd": "systemctl enable --now docker.socket", "why": "Start Docker when something needs it", "as": "root"},
  {"cmd": "usermod -aG docker demo", "why": "Let you run docker without sudo", "as": "root"}]}
JSON
L=/usr/local/lib/dvarapala
exec unshare -rm sh -c 'mount --bind /dev/null "/run/user/'"$(id -u)"'/ekatva-root.sock" 2>/dev/null; exec unshare -U --map-user='"$(id -u)"' --map-group='"$(id -g)"' "$0" "$@"' \
  /usr/bin/env -i WAYLAND_DISPLAY="$WAYLAND_DISPLAY" XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" HOME="$HOME" LANG=C.UTF-8 \
  XDG_CONFIG_HOME=$L/config XDG_DATA_HOME=$L/data XDG_DATA_DIRS=/usr/local/share:/usr/share XDG_CACHE_HOME="$base/cache" \
  GDK_DPI_SCALE="${GDK_DPI_SCALE:-1}" PATH=/usr/local/bin:/usr/bin DBUS_SESSION_BUS_ADDRESS="$DBUS_SESSION_BUS_ADDRESS" /usr/bin/python3 -I $L/dialog.py "$base/$rid"
