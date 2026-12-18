# Helpers for event-driven scenes (sourced by a scene.sh): on a busy machine fixed times drift, so a scene waits for what
# it needs and writes a mark at every step; fit.py turns the marks into scene.json's raw times (from the take's end).
: > "$O/marks"
mark() { echo "$1 $EPOCHREALTIME" >> "$O/marks"; }
pause() { sleep "$1"; }
FVPY=${TOUR_PYTHON:-/home/yash/.cache/vayu-tours/venv/bin/python}
# true when the window whose app_id matches $1 is on screen and shows text (bright pixels), not an empty frame
painted() {
  local g; g=$(swaymsg -t get_tree | python3 -c "
import json,re,sys
def f(n):
    if re.search(sys.argv[1], str(n.get('app_id') or '')):
        r=n['rect']; print(f\"{r['x']},{r['y']} {r['width']}x{r['height']}\"); sys.exit()
    for c in n.get('nodes',[])+n.get('floating_nodes',[]): f(c)
f(json.load(sys.stdin))" "$1")
  [ -n "$g" ] || return 1
  grim -g "$g" -t ppm - 2>/dev/null | "$FVPY" -c "
import sys; from PIL import Image
im=Image.open(sys.stdin.buffer).convert('L'); n=sum(1 for p in im.getdata() if p>170)
sys.exit(0 if n > ${2:-400} else 1)"
}
waitfor() { local i; for i in $(seq $((${2:-40} * 2))); do eval "$1" && return 0; sleep 0.5; done; echo "waitfor timed out: $1" >> "$O/marks.err"; return 1; }
type_slow() { wtype -k Shift_L -s 80 -d 95 "$1"; }
# Terminals start slowly on a busy machine, so they start off camera (warm.sh): `stage <class> <min bright px> <cmd>`
# opens kitty, waits until it has drawn, and parks it in the scratchpad; `reveal <class> [x y]` brings it back at once.
# A command that should only begin on camera waits for `go <name>` (gated: `gate <name> <cmd>`).
KITTY="env -u DBUS_SESSION_BUS_ADDRESS kitty -o confirm_os_window_close=0"
stage() { local c=$1 px=$2; shift 2
  swaymsg -q "exec $KITTY --class $c $*"; waitfor "painted '^$c\$' $px" 90; pause 0.5; swaymsg -q "[app_id=\"^$c\$\"] move scratchpad"; }
reveal() { swaymsg -q "[app_id=\"^$1\$\"] scratchpad show"; swaymsg -q "[app_id=\"^$1\$\"] focus"; [ -n "$2" ] && swaymsg -q "[app_id=\"^$1\$\"] move position $2 $3"; return 0; }
gate() { local n=$1; shift; echo "$R/fakes/gate.sh $n $*"; }
go() { touch "$XDG_RUNTIME_DIR/go-$1"; }
# geometry of the window whose app_id matches $1, as grim wants it
geom() { swaymsg -t get_tree | python3 -c "
import json,re,sys
def f(n):
    if re.search(sys.argv[1], str(n.get('app_id') or '')):
        r=n['rect']; print(f\"{r['x']},{r['y']} {r['width']}x{r['height']}\"); sys.exit()
    for c in n.get('nodes',[])+n.get('floating_nodes',[]): f(c)
f(json.load(sys.stdin))" "$1"; }
# press a key in the window matching $1 and wait until it shows the result (settle.py): `step <app> <key...>`
step() { local app=$1 g; shift; g=$(geom "$app"); grim -g "$g" "$O/.before.png" 2>/dev/null
  for k in "$@"; do key "$k"; done
  "$FVPY" "$R/scenes/settle.py" "$g" "$O/.before.png" ${STEP_WAIT:-15} || echo "step $* did not settle" >> "$O/marks.err"; }
# run a command in a staged demo shell (fakes/varna/shell.sh) and wait until its prompt is back: `run_cmd "<text>"`
run_cmd() { local f=$XDG_RUNTIME_DIR/tour-prompt a; a=$(cat "$f" 2>/dev/null); type_slow "$1"; pause 0.3; key Return
  waitfor "[ \"\$(cat $f 2>/dev/null)\" != \"$a\" ]" 30; pause 0.6; }
