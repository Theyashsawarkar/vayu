#!/bin/bash
# Record a scene on the REAL desktop (only when the user asked for it and isn't using the laptop), on an empty workspace,
# with the same timeline as the headless scene. Real data is kept off camera: Vyom restarts with the demo hook (Wi-Fi
# names and addresses made up), the wallpaper is M82, notifications are on do-not-disturb, the pointer is hidden.
# Everything it changes (volume, Jyoti, wallpaper, pointer, Vyom, workspace) is put back on exit, even on failure.
#   real-record.sh <scene> [workspace]
set -uo pipefail
R=$(cd "$(dirname "$(readlink -f "$0")")" && pwd); SCENE=${1:?scene}; WS=${2:-5}
SD=$R/scenes/$SCENE; O=$SD/out; mkdir -p "$O"; mode=record
out=$(swaymsg -t get_outputs | python3 -c "import json,sys; print([o['name'] for o in json.load(sys.stdin) if o['focused']][0])")
back_ws=$(swaymsg -t get_workspaces | python3 -c "import json,sys; print([w['name'] for w in json.load(sys.stdin) if w['focused']][0])")
vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $2}')
nmode=$(akashvani mode 2>/dev/null | head -1)
jyoti=$(python3 -c "import json; print(json.load(open('$HOME/.local/state/ekatva/jyoti.json')).get('level',''))" 2>/dev/null)
wall=$(ps -o args= -C swaybg | sed -n 's/.* -i \([^ ]*\).*/\1/p' | head -1)
echo "saved: ws=$back_ws vol=$vol notifications=$nmode jyoti=$jyoti wall=$wall"

restore() {
  set +e
  [ -n "${guard:-}" ] && kill "$guard" 2>/dev/null
  [ -n "${rec:-}" ] && kill -INT "$rec" 2>/dev/null && wait "$rec" 2>/dev/null
  gdbus call --session --dest dev.vayu.Vyom --object-path /dev/vayu/Vyom --method org.gtk.Actions.Activate close '[]' '{}' >/dev/null 2>&1
  swaymsg -q '[app_id="tour-window"] kill'
  wpctl set-volume @DEFAULT_AUDIO_SINK@ "$vol"
  case $jyoti in high) ~/.local/bin/jyoti-toggle.sh nandadipa;; on) ~/.local/bin/jyoti-toggle.sh akhanda;; off) ~/.local/bin/jyoti-toggle.sh off;; esac >/dev/null 2>&1
  [ -n "$nmode" ] && akashvani mode -s "$nmode" >/dev/null 2>&1
  [ -n "$wall" ] && swaymsg -q "output * bg $wall fill"
  swaymsg -q "seat * hide_cursor 0"
  rm -f "$DROP"; systemctl --user daemon-reload
  # a lock started from Vyom used to die with it (the red screen); vayu-lock now runs in its own scope, and if the
  # screen is locked anyway, lock it again after the restart rather than leave it without a lock
  was_locked=; pgrep -x swaylock >/dev/null && was_locked=1
  systemctl --user restart vyom
  [ -n "$was_locked" ] && ! pgrep -x swaylock >/dev/null && swaymsg -q "exec ~/.local/bin/vayu-lock"
  swaymsg -q "workspace $back_ws"
  echo "restored: volume $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $2}'), jyoti $(python3 -c "import json; print(json.load(open('$HOME/.local/state/ekatva/jyoti.json')).get('level',''))" 2>/dev/null), workspace $back_ws"
}
trap restore EXIT

# never while someone is at the laptop: wait for 90 quiet seconds (up to 15 minutes), and stop the moment a real key,
# click or touch comes during the run (idle.py watch; the trap puts everything back)
trap 'exit 130' TERM INT
if [ "${TOUR_SHOTS:-}" != 1 ] && ! python3 "$R/idle.py" wait "${TOUR_IDLE:-90}" 900; then
  echo "someone is using the laptop: not recording" >&2; trap - EXIT; exit 1
fi
python3 "$R/idle.py" watch $$ & guard=$!
# never while the screen is locked: the keys would go to the lock screen (and nothing could be recorded)
if pgrep -x swaylock >/dev/null; then echo "the screen is locked: unlock it first" >&2; trap - EXIT; exit 1; fi
# off camera: demo Wi-Fi in Vyom, M82, nothing pops up, no pointer, an empty workspace (nothing else is opened)
akashvani mode -s dnd >/dev/null 2>&1
python3 "$R/setup.py" >/dev/null                         # the tour's config: lock, power, Jyoti, notifications as stand-ins
PS=$(python3 -c "import json,sys; print(json.load(open(sys.argv[1])).get('panel_scale', 1.25))" "$SD/scene.json" 2>/dev/null || echo 1.25)
sed -i "0,/^scale = .*/s//scale = $PS/" "$R/cfg/vyom/config.toml"   # the scene's panel size, as in the headless session
mkdir -p "$R/state/home/notification-mode" "$R/state/home/ekatva"
echo normal > "$R/state/home/notification-mode/current"; echo '{"level":"off"}' > "$R/state/home/ekatva/jyoti.json"
# only Vyom gets the tour's environment (a runtime drop-in, gone on exit or reboot), never the whole user manager: a timer
# firing mid-take must not inherit the hook. Its tool state (ganit's tape, bhava's recents, dvara's dock) is a private
# copy for the take, so nothing of yours shows and nothing it does stays.
TS=$R/state/real-xdg; rm -rf "$TS"; mkdir -p "$TS/vyom"
for f in dvara-usage vyom-uses ganit-rates; do cp "$HOME/.local/state/vyom/$f.json" "$TS/vyom/" 2>/dev/null; done
[ -f "$SD/state.sh" ] && . "$SD/state.sh"              # a scene's own demo state (e.g. a tape of made-up sums)
DROP=/run/user/$(id -u)/systemd/user/vyom.service.d/tour.conf; mkdir -p "$(dirname "$DROP")"
printf '[Service]\nEnvironment=PYTHONPATH=%s TOUR_REAL=1 TOUR_SNAPS=%s TOUR_VYOM_CONFIG=%s TOUR_STATE=%s XDG_STATE_HOME=%s\n' \
  "$R/hook" "$R/state/none" "$R/cfg/vyom/config.toml" "$R/state" "$TS" > "$DROP"
systemctl --user daemon-reload
systemctl --user restart vyom
swaymsg -q "output * bg $R/M82_Galactic_Wind.jpg fill"
swaymsg -q "workspace $WS"
swaymsg -q "seat * hide_cursor 1"; swaymsg -q "seat - cursor set 960 1079"
sleep 6                                                  # Vyom warms up
locked() { pgrep -x swaylock >/dev/null; }
# a key only while the screen is unlocked: if anything ever locks it mid-run, stop at once (the trap restores)
key() { locked && { echo "the screen locked during the run: stopped" >&2; exit 1; }; wtype -s 120 -k "$1"; }
type_slow() { wtype -d 95 "$1"; }
panel() { vyom "$1" >/dev/null 2>&1; }
close() { gdbus call --session --dest dev.vayu.Vyom --object-path /dev/vayu/Vyom --method org.gtk.Actions.Activate close '[]' '{}' >/dev/null 2>&1; }
shot() { [ "${TOUR_SHOTS:-}" = 1 ] && grim -o "$out" "$O/real-$1.png"; return 0; }
panel "${PANEL:-$SCENE}"; sleep 3; close; sleep 2                  # opened once, so it opens instantly on camera

[ "${TOUR_SHOTS:-}" = 1 ] || { wf-recorder -o "$out" --no-damage -c libx264rgb -p crf=8 -p preset=ultrafast -f "$O/raw.mkv" >"$O/rec.log" 2>&1 & rec=$!; }
sleep 1.5
t0=$EPOCHREALTIME
at() { local d; d=$(awk -v a="$1" -v n="$EPOCHREALTIME" -v t="$t0" 'BEGIN{d=a-(n-t); if (d>0) printf "%.3f", d; else print 0}'); sleep "$d"; }
. "$SD/scene.sh"
[ -n "${rec:-}" ] && { kill -INT "$rec"; wait "$rec"; rec=; }
[ "${TOUR_SHOTS:-}" = 1 ] || echo "recorded $(ffprobe -v error -show_entries format=duration -of csv=p=0 "$O/raw.mkv")s"
