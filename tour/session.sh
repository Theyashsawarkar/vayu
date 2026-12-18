#!/bin/bash
# A tour of Vayu or one of its tools, recorded in a private headless sway with demo data only. Never the real desktop.
# Run with:  SCENE=<name> run.sh shots|record|solo   (run.sh sets a private XDG_RUNTIME_DIR and D-Bus first);
# the scene's timeline is scenes/<name>/scene.sh, sourced at the end of this setup.
mode=${1:-shots}
R=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SCENE=${SCENE:-vayu}; SD=$R/scenes/$SCENE
O=$SD/out; mkdir -p "$O"
unset SWAYSOCK I3SOCK LD_PRELOAD DISPLAY WAYLAND_DISPLAY MPD_HOST MPD_PORT TMUX TMUX_PANE   # (TMUX: else kitty pictures go out wrapped for a tmux that isn't there)
export WLR_BACKENDS=headless WLR_LIBINPUT_NO_DEVICES=1 WLR_RENDERER=${REC_RENDERER:-gles2}
export XDG_CONFIG_HOME=$R/cfg XDG_STATE_HOME=$R/state XDG_CACHE_HOME=$R/cache XDG_DATA_HOME=$R/data
rm -rf "$R/state" "$R/cache" "$R/data"; mkdir -p "$XDG_STATE_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME"
export GTK_A11Y=none NO_AT_BRIDGE=1 GDK_DEBUG=no-portals GTK_USE_PORTAL=0
export PATH=$R/fakes/tarang/bin:$R/fakes/setu/bin:$PATH TARANG_FAKE_STATE=$R/fakes/tarang/state.json   # made-up networks and devices
# no real system bus: the tour's desktop must never change the machine it runs on (once, kendra's power pill set the real
# power profile over it). Its data comes from the stand-ins (nmcli, bluetoothctl, upower, pactl...), never the real services.
export TOUR_SNAPS=$R/fakes/snapshots
[ "$TOUR_DUMP" = 1 ] || export DBUS_SYSTEM_BUS_ADDRESS=unix:path=$R/state/no-system-bus   # (a dump run reads the real one, once)
export PATH=$R/fakes/home/bin:$PATH TOUR_STATE=$R/state          # volume, brightness, power, modes: stand-ins, never the real ones
mkdir -p "$R/state/home/notification-mode" "$R/state/home/ekatva"
echo normal > "$R/state/home/notification-mode/current"; echo '{"level":"off"}' > "$R/state/home/ekatva/jyoti.json"
export PYTHONPATH=$R/hook                                           # Vyom's live state: demo networks and devices
# the plugins, nāda and the app list live under the real data dir; link them into the private one
mkdir -p "$XDG_DATA_HOME/vyom" && ln -s /home/yash/.local/share/vyom/plugins "$XDG_DATA_HOME/vyom/plugins"
ln -s /home/yash/.local/share/nada "$XDG_DATA_HOME/nada"
ln -s /home/yash/.local/share/applications "$XDG_DATA_HOME/applications" 2>/dev/null
ln -s /home/yash/.local/share/nvim "$XDG_DATA_HOME/nvim"      # Neovim's installed plugins (else it installs them on camera)

# a private MPD with the demo library, on a socket in the private runtime dir (never the real one)
mkdir -p "$XDG_RUNTIME_DIR/mpd"
rm -f "$XDG_RUNTIME_DIR/mpd/socket"            # a socket left by an earlier run would look ready before MPD is
sed -e "s|@R@|$R|g" -e "s|^bind_to_address .*|bind_to_address \"$XDG_RUNTIME_DIR/mpd/socket\"|" "$R/mpd.conf" > "$XDG_RUNTIME_DIR/mpd.conf"
mpd --no-daemon "$XDG_RUNTIME_DIR/mpd.conf" >"$O/mpd.log" 2>&1 & mpdpid=$!
export MPD_HOST=$XDG_RUNTIME_DIR/mpd/socket
for _ in $(seq 40); do [ -S "$MPD_HOST" ] && break; sleep 0.25; done
mpc_() { python3 - "$@" <<'PY'
import socket, sys, os, time
s = socket.socket(socket.AF_UNIX); s.connect(os.environ["MPD_HOST"]); f = s.makefile("rwb")
f.readline()
for cmd in sys.argv[1:]:
    f.write((cmd + "\n").encode()); f.flush()
    while True:
        l = f.readline().decode()
        if l.startswith(("OK", "ACK")) or not l: break
    if cmd.startswith("update"):           # wait until MPD has read the whole demo library
        for _ in range(60):
            time.sleep(0.25); f.write(b"stats\n"); f.flush(); n = 0
            while True:
                l = f.readline().decode()
                if l.startswith("songs:"): n = int(l.split()[1])
                if l.startswith(("OK", "ACK")) or not l: break
            if n >= 10: break
PY
}
mpc_ "update" "clear" 'add "Anila Collective"' 'add "Pavana Trio/Sadāgati"' "play 0" "seekcur 74" "setvol 70"

sway -c "$R/sway.conf" >"$O/sway.log" 2>&1 & swaypid=$!
for _ in $(seq 60); do ls "$XDG_RUNTIME_DIR"/sway-ipc.*.sock >/dev/null 2>&1 && break; sleep 0.25; done; sleep 1
export WAYLAND_DISPLAY=$(ls "$XDG_RUNTIME_DIR" | grep -m1 '^wayland-[0-9]*$')
export SWAYSOCK=$(ls "$XDG_RUNTIME_DIR"/sway-ipc.*.sock 2>/dev/null | head -1) I3SOCK=$SWAYSOCK
if [ ! -S "$SWAYSOCK" ] || [ -z "$WAYLAND_DISPLAY" ]; then echo "no nested sway" >&2; kill $swaypid $mpdpid; exit 1; fi
case $SWAYSOCK in "$XDG_RUNTIME_DIR"/*) ;; *) echo "socket not private, stopping" >&2; kill $swaypid $mpdpid; exit 1;; esac

[ -n "$WALL" ] && swaymsg -q "output * bg $WALL fill"   # a wallpaper to try
# a tool's tour draws its panels bigger (scene.json panel_scale, Vyom's own scale; 1.25 otherwise), so the tool fills much
# of the frame, sharp, while the desktop is recorded at its plain 1920x1080 (any output scale is too slow to capture live)
PS=$(python3 -c "import json,sys; print(json.load(open(sys.argv[1])).get('panel_scale', 1.25))" "$SD/scene.json" 2>/dev/null || echo 1.25)
sed -i "0,/^scale = .*/s//scale = $PS/" "$XDG_CONFIG_HOME/vyom/config.toml"
wl-paste --watch cliphist store >/dev/null 2>&1 & clip=$!
waybar >"$O/waybar.log" 2>&1 & bar=$!
vyom daemon >"$O/vyom.log" 2>&1 & vd=$!
nada daemon >"$O/nada.log" 2>&1 & nd=$!
sleep 4
# a few things on the clipboard, as if copied through the day
for c in "git switch -c feature/glass-panels" "https://vayu.theyashsawarkar.dev" "systemctl --user restart vyom" "Meeting moved to 4 pm, same room" "ssh dev@build-01"; do
  printf '%s' "$c" | wl-copy; sleep 0.6
done
wtype -s 200 -k Shift_L                      # warm-up: the first key may be dropped

shot() { [ "$mode" = shots ] && grim "$O/$1.png"; [ "$mode" = wall ] && grim "$O/wall-${WALLNAME}-$1.png"; [ "$mode" = solo ] && grim "$O/solo-$1.png"; return 0; }
finish() { [ -n "$rec" ] && { kill -INT $rec; wait $rec; }; kill $vd $bar $nd $clip 2>/dev/null; sleep 0.5; kill $swaypid 2>/dev/null; wait $swaypid 2>/dev/null; kill $mpdpid 2>/dev/null; echo done; exit 0; }
key() { wtype -s 120 -k "$1"; }
type_slow() { wtype -d 95 "$1"; }
panel() { vyom "$1" >/dev/null 2>&1; }
close() { gdbus call --session --dest dev.vayu.Vyom --object-path /dev/vayu/Vyom --method org.gtk.Actions.Activate close '[]' '{}' >/dev/null 2>&1; }

# off camera: a scene may set the desktop up first (scenes/<name>/warm.sh: windows open, a panel opened once so it opens instantly)
[ -f "$SD/warm.sh" ] && . "$SD/warm.sh"
if [ "$mode" = record ]; then
  wf-recorder -o HEADLESS-1 --no-damage -c libx264rgb -p crf=8 -p preset=ultrafast -f "$O/raw.mkv" >"$O/rec.log" 2>&1 & rec=$!
  sleep 1.5
fi
t0=$EPOCHREALTIME
at() { local d; d=$(awk -v a="$1" -v n="$EPOCHREALTIME" -v t="$t0" 'BEGIN{d=a-(n-t); if (d>0) printf "%.3f", d; else print 0}'); sleep "$d"; }

. "$SD/scene.sh"

[ -n "$rec" ] && { kill -INT $rec; wait $rec; }
kill $vd $bar $nd $clip 2>/dev/null; sleep 0.5; kill $swaypid 2>/dev/null; wait $swaypid 2>/dev/null; kill $mpdpid 2>/dev/null
echo done
