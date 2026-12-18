#!/bin/bash
# sangam's tour: the stand-in gh first on PATH (made-up repos, people and PRs), a made-up home for its config and cache,
# started outside any git repo. Usage: run.sh <kit dir>
R=$1; H=$R/state/sangam-home
mkdir -p "$H/.local/state/varna" "$H/.cache" "$H/.config"
cp -f /home/yash/.local/state/varna/fzf.sh /home/yash/.local/state/varna/palette.json "$H/.local/state/varna/" 2>/dev/null
export HOME=$H XDG_STATE_HOME=$H/.local/state XDG_CACHE_HOME=$H/.cache XDG_CONFIG_HOME=$H/.config
export PATH=$R/fakes/sangam/bin:$PATH GH_CONFIG_DIR=$H/.config/gh
unset GH_TOKEN GITHUB_TOKEN
cd "$H"
exec sangam
