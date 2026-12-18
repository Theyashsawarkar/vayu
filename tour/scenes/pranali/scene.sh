# pranali's tour: a tool's daemon on the left (a made-up "clock"), an agent on the right whose MCP server is
# `pranali clock`. The agent asks, the daemon answers through the pipe; the daemon restarts mid-call and the agent
# carries on. Nothing real: both sides are the kit's fakes/pranali. Event-driven; terminals staged in warm.sh.
. "$R/scenes/lib.sh"
F=$R/fakes/pranali
pause 1.6; mark start
reveal tour-d 200 262; go d; mark daemon
pause 4.0
reveal tour-a 980 262; go a; mark agent
pause 9.0; mark kill
pkill -f "$F/daemon.py"
pause 8.0; mark back
pause 2.4
swaymsg -q '[app_id="^tour-[ad]$"] kill'
pause 0.6; mark end
