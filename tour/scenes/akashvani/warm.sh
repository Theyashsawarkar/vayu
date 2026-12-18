# off camera: a day's notifications, all made up (people, mail, pull requests), then akashvani opened once
n() { notify-send -a "$1" "$2" "$3"; sleep 0.4; }
n narada "Asha Verma" "Re: Thursday's design review: moved to 4 pm, same room. I'll bring the prototypes."
n sangam "PR #482 approved" "glass-panels: Mira approved your changes"
n kosha "3 updates ready" "nāda, vesha and tarang have new versions"
n narada "Rohan Iyer" "Lunch at 1? The new place on 4th street."
n sangam "CI passed" "vayu/main: build and tests green in 3 min"
n Calendar "Standup in 5 minutes" "Room 3, or the usual call link"
sleep 4; panel akashvani; sleep 3; close; sleep 2
