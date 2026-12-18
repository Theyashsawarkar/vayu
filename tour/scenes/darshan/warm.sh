# off camera: darshan opened once on the demo PDF (Python, fonts and the PDF renderer warm), so on camera it opens at once
swaymsg -q "exec kitty --class tour-warm -o confirm_os_window_close=0 $R/fakes/darshan/run.sh $R"; sleep 9
swaymsg -q '[app_id="tour-warm"] kill'; sleep 2
