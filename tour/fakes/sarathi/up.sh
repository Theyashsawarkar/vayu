#!/bin/bash
# Sārathi for the tour, fully apart from the real one: a throwaway Postgres container (no volume, its data in memory,
# its own name and port), a made-up home (no AI keys: nothing can call a paid model), the daemon on its own port with
# the watchers off, made-up data only. Writes the daemon's PID to $R/state/sarathi.pid; down.sh stops exactly these.
#   up.sh <kit dir>
set -u
R=$1; H=$R/state/sarathi-home; PORT=4399
mkdir -p "$H/.config/sarathi" "$H/.local/share" "$H/.local/state" "$H/.cache"
env -u DOCKER_HOST docker rm -f vayu-tour-sarathi-pg >/dev/null 2>&1
# a host port Docker picks (a fixed one was once taken by another project's test database): the demo only ever talks to
# this container, and stops if it isn't up
env -u DOCKER_HOST docker run -d --rm --name vayu-tour-sarathi-pg -e POSTGRES_USER=sarathi -e POSTGRES_PASSWORD=tour -e POSTGRES_DB=sarathi \
  -p 127.0.0.1::5432 --tmpfs /var/lib/postgresql/data postgres:17-alpine >/dev/null || { echo "no tour database" >&2; exit 1; }
PG=$(env -u DOCKER_HOST docker port vayu-tour-sarathi-pg 5432/tcp | head -1 | sed 's/.*://')
[ -n "$PG" ] || { echo "no tour database port" >&2; exit 1; }
for _ in $(seq 60); do env -u DOCKER_HOST docker exec vayu-tour-sarathi-pg pg_isready -U sarathi >/dev/null 2>&1 && break; sleep 0.5; done
if ss -ltn | grep -q "127.0.0.1:$PORT "; then echo "port $PORT is taken" >&2; exit 1; fi
DB=postgres://sarathi:tour@127.0.0.1:$PG/sarathi
echo "DATABASE_URL=$DB" > "$H/.config/sarathi/db.env"
export HOME=$H XDG_CONFIG_HOME=$H/.config XDG_DATA_HOME=$H/.local/share XDG_STATE_HOME=$H/.local/state XDG_CACHE_HOME=$H/.cache
export SARATHI_PORT=$PORT SARATHI_WATCH=off SARATHI_PG_CONTAINER=vayu-tour-sarathi-pg DATABASE_URL=$DB
unset GEMINI_API_KEY OPENROUTER_API_KEY ANTHROPIC_API_KEY OPENAI_API_KEY GOOGLE_API_KEY
sarathi daemon > "$R/state/sarathi-daemon.log" 2>&1 & echo $! > "$R/state/sarathi.pid"
for _ in $(seq 60); do curl -s -o /dev/null "http://127.0.0.1:$PORT/" && break; sleep 0.5; done
# a made-up day: karma, a budget, some spending
s() { sarathi "$@" >/dev/null 2>&1; }
s add "Morning run, 5 km" ; s add "Write the release notes" ; s add "Read 20 pages" ; s add "Call the bank about the card" ; s add "Gym: push day"
s budget income Salary 120000 ; s budget fixed Rent 28000 ; s budget flex Food 12000 ; s budget flex Travel 4000 ; s budget saving SIP 20000
s spend 240 Food "Lunch with the team" ; s spend 180 Travel "Metro card top-up" ; s spend 640 Food "Groceries"
echo "sarathi demo up on http://127.0.0.1:$PORT"
