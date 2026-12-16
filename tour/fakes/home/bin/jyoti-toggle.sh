#!/bin/bash
. "$(dirname "$0")/_state"; mkdir -p "$ST/ekatva"; f=$ST/ekatva/jyoti.json
case $1 in akhanda) l=on;; nandadipa) l=high;; *) grep -q '"level":"off"' $f 2>/dev/null && l=on || l=off;; esac
printf '{"level":"%s"}\n' "$l" > $f
