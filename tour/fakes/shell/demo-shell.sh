#!/bin/bash
# A terminal tool's tour: a clean shell in a made-up home (nothing installed, nothing of the user's), Vayu's theme copied in,
# a short prompt. Usage: demo-shell.sh <kit dir>
R=$1; H=$R/state/demo-home
mkdir -p "$H/.local/share" "$H/.local/state/varna" "$H/.cache" "$H/.config" "$H/.local/bin"
cp -f /home/yash/.local/state/varna/palette.json "$H/.local/state/varna/" 2>/dev/null
cp -f /home/yash/.local/state/varna/*.toml "$H/.local/state/varna/" 2>/dev/null
export HOME=$H XDG_DATA_HOME=$H/.local/share XDG_STATE_HOME=$H/.local/state XDG_CACHE_HOME=$H/.cache XDG_CONFIG_HOME=$H/.config
export PATH=$H/.local/bin:$PATH
cd "$H"
export PS1='\[\e[38;5;245m\]~\[\e[0m\] \[\e[38;5;183m\]❯\[\e[0m\] '
exec bash --norc --noprofile -i
