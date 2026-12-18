# kosha's tour (sourced by session.sh): a clean shell in a made-up home (fakes/shell/demo-shell.sh: nothing installed,
# nothing of the user's), real commands against the real package list; the install goes into that made-up home.
# Raw time is about at + 1.6 s.
term() { swaymsg -q "exec kitty --class tour-term -o confirm_os_window_close=0 $1"; }
run() { wtype -M ctrl -k l -m ctrl -s 400 -d 95 "$1" -s 250 -k Return; }    # clear, then type the command (one wtype: no key lost)
at 0.4; shot desk
at 2.0; term "$R/fakes/shell/demo-shell.sh $R"
# (the camera glides in at raw 4.6)
at 5.4; run "kosha search docker"
at 10.6; run "kosha info nada"
at 15.8; run "kosha install ganit -y"
at 24.6; run "kosha doctor"
# (the camera glides back out at raw 31.8)
at 33.0; swaymsg -q '[app_id="tour-term"] kill'
at 34.0
