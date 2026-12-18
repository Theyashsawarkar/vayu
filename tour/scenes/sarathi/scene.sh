# Sārathi's tour: its dashboard, a made-up day: Kurukṣetra (the day's karma and the money left), Artha (the budget and
# what was spent), Vyāyāma (the gym library). A demo copy, nothing real (fakes/sarathi). Event-driven (lib.sh, fit.py).
. "$R/scenes/lib.sh"
cid() { swaymsg -t get_tree | python3 -c "
import json,re,sys
ids=[]
def f(n):
    if re.search('(?i)chrom', str(n.get('app_id') or '')): ids.append(n['id'])
    for c in n.get('nodes',[])+n.get('floating_nodes',[]): f(c)
f(json.load(sys.stdin)); print(ids[-1] if ids else '')"; }
page() { swaymsg -q "exec chromium --ozone-platform=wayland --user-data-dir=$R/state/sarathi-chrome --no-first-run --no-default-browser-check --disable-gpu --password-store=basic --hide-crash-restore-bubble --force-dark-mode --app=http://127.0.0.1:4399/$1"; }
swap() { local old; old=$(cid); page "$1"; pause 2.6; swaymsg -q "[con_id=$old] kill"; }
pause 1.6; mark start
swaymsg -q '[app_id="(?i)chrom"] scratchpad show'; mark open
pause 7.0; mark money; swap artha
pause 6.0; mark gym; swap 'vyayama#library'                 # the Exercises tab (its id is library)
pause 6.0; mark out; pause 2.2
swaymsg -q '[app_id="(?i)chrom"] kill'; pause 0.6
bash "$R/fakes/sarathi/down.sh" "$R" >/dev/null 2>&1; mark end
