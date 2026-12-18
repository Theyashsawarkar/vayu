# off camera: drishya's daemon in the made-up home (fakes/drishya/env.sh), its library opened once so the thumbnails
# are made, then hidden
( . "$R/fakes/drishya/env.sh"; exec drishya daemon ) > "$O/drishya.log" 2>&1 &
sleep 8
( . "$R/fakes/drishya/env.sh"; drishya show; sleep 1; drishya tab library ) >/dev/null 2>&1
sleep 3; key l; sleep 1; key Return; sleep 6; key BackSpace; sleep 2; key h; sleep 1
( . "$R/fakes/drishya/env.sh"; drishya hide ) >/dev/null 2>&1; sleep 2
