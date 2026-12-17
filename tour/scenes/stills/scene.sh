# stills for the sites (headless, demo data only): panels alone on M82, and terminal tools in a translucent kitty
win() { swaymsg -t get_tree > "$O/tree-$1.json"; shot "$1"; }
term() { swaymsg -q "exec kitty --class tour-term -o confirm_os_window_close=0 $1"; }
at 0.5; shot empty
at 1.0; vyom urja demo >/dev/null 2>&1
at 8.0; shot urja
at 8.6; close
at 9.4; panel raga
at 11.0; type_slow "ambient piano"
at 26.0; shot raga
at 26.6; close
at 27.5; term "narada demo"
at 32.0; win narada
at 32.5; swaymsg -q '[app_id="tour-term"] kill'
at 33.5; term "$R/build/vaikhari demo"
at 39.0; win vaikhari
at 39.5; swaymsg -q '[app_id="tour-term"] kill'
at 40.5; term "sh -c 'pranali --help; printf \"\\033[?25l\"; sleep 30'"
at 43.0; win pranali
at 43.5; swaymsg -q '[app_id="tour-term"] kill'
at 44.5; term "sh -c 'sutradhar --help; printf \"\\033[?25l\"; sleep 30'"
at 47.0; win sutradhar
at 47.5; swaymsg -q '[app_id="tour-term"] kill'
at 48.5
