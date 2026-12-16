# The Vayu tour's timeline (sourced by session.sh, which has set up the desktop and the helpers:
# at <seconds>, shot <name>, key <key>, type_slow <text>, panel <tool>, close, mpc_ ..., $mode).
# the empty desktop: the bar, the wallpaper, nothing else
at 0.5; shot empty
# windows spin up and tile themselves
at 3.0; [ "$mode" != solo ] && swaymsg -q "exec kitty -o confirm_os_window_close=0 -o remember_window_size=no nvim -R --cmd \"hi Cursor blend=100\" --cmd \"set guicursor=a:Cursor/lCursor\" -c \"hi Cursor blend=100\" -c \"set nocursorline\" /home/yash/dotfiles/vyom/.config/vyom/config.toml"
at 4.8; [ "$mode" != solo ] && swaymsg -q "exec kitty -o confirm_os_window_close=0 narada demo"
at 7.0; shot tiled
# apps: find the music player and open it
at 8.0; panel dvara
at 9.2; wtype -s 120 -k Shift_L; type_slow "term"
at 10.6; shot dvara
at 11.4; close
# music: nāda (queued again just before: the player's first start empties the queue)
at 11.6; mpc_ "clear" 'add "Anila Collective"' 'add "Pavana Trio/Sadāgati"' "play 0" "seekcur 74" "status" >>"$O/mpd-status.log" 2>&1
at 12.0; nada show >/dev/null 2>&1
at 13.8; shot nada
at 14.6; nada tab library >/dev/null 2>&1
at 15.6; shot nada-library
at 16.6; nada hide >/dev/null 2>&1
# quick settings
at 17.2; panel kendra
at 19.4; shot kendra
[ "$mode" = wall ] && finish
at 21.2; close
# Wi-Fi
at 22.0; panel tarang
at 23.4; key Down
at 24.2; key Down; shot tarang
at 26.2; close
# Bluetooth
at 27.0; panel setu
at 28.6; key Down; shot setu
at 31.0; close
# notifications
at 31.8; notify-send -a "kosha" "3 updates ready" "dvara, tarang and varna have new releases"
at 32.8; notify-send -a "ekatva" "Phone linked" "Calls, messages and files, end to end encrypted"
at 34.0; shot notifications
at 35.0; panel akashvani
at 36.2; shot history
at 38.0; close
# clipboard
at 38.8; panel smriti
at 40.0; key Down
at 40.8; key Down; shot smriti
at 43.0; close
# every key
at 43.8; panel mudra
at 45.0; type_slow "kill window"
at 46.8; shot mudra
at 47.6; close
# emoji
at 48.4; panel bhava
at 49.6; type_slow "wind"
at 51.0; shot bhava
at 51.8; close
# calculator
at 52.6; panel ganit
at 53.6; type_slow "2^10 + 18*7"
at 55.6; shot ganit
at 56.6; close
at 58.4
