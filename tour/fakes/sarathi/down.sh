#!/bin/bash
# stops exactly what up.sh started: the daemon (by its saved PID) and the throwaway container
R=$1; p=$(cat "$R/state/sarathi.pid" 2>/dev/null); [ -n "$p" ] && kill "$p" 2>/dev/null
env -u DOCKER_HOST docker rm -f vayu-tour-sarathi-pg >/dev/null 2>&1; rm -f "$R/state/sarathi.pid"; echo down
