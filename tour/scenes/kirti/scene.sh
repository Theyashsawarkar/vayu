# Kīrti's tour: its panel over the made-up store (warm.sh): Home's numbers, the posts, one story as LinkedIn shows it,
# the network board, the ideas. Nothing goes anywhere: every outside effect is faked. Event-driven: each step is marked
# when the panel shows it (scenes/lib.sh step, fit.py).
. "$R/scenes/lib.sh"
V='^dev.vayu.Vyom$'
pause 2.0; mark start
panel kirti
waitfor "painted '$V' 800" 40; pause 0.6; mark open
pause 3.4
step "$V" Tab; mark posts; pause 2.6
step "$V" Return; mark story; pause 3.0
step "$V" Escape; pause 0.4
step "$V" Tab; mark network; pause 3.0
step "$V" Tab; mark ideas; pause 3.0
mark out; pause 2.0; close; pause 0.8; mark end
