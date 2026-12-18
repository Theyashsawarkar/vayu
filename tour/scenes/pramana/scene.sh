# pramana's tour (sourced by session.sh): `pramana --preview`, its window on a sample request with no polkit behind it
# (nothing can be authenticated). The password typed is made up; Enter is never pressed. Raw time is about at + 1.6 s.
at 0.4; shot desk
at 1.4; pramana --preview >/dev/null 2>&1 &
# (the camera glides in at raw 7.0)
at 10.6; wtype -s 300 -d 150 "not-a-real-one"
at 15.4; key Escape
# (the camera glides back out at raw 18.6)
at 20.0
