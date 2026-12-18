# drishya's tour (sourced): a made-up home whose only videos are the tour's own (fakes/drishya/Videos: Vayu's and kendra's
# tours, a zoom into M82), no browser to borrow a YouTube sign-in from, Vayu's theme copied in. Needs R (the kit).
H=$R/state/drishya-home
mkdir -p "$H/.config/drishya" "$H/.local/state/varna" "$H/.cache"
[ -e "$H/Videos" ] || cp -r "$R/fakes/drishya/Videos" "$H/Videos"
cp -f /home/yash/.local/state/varna/palette.json "$H/.local/state/varna/" 2>/dev/null
printf '[drishya]\nvideo_dirs = ["~/Videos"]\ndownload_dir = "~/Videos/YouTube"\nautoplay = false\n' > "$H/.config/drishya/config.toml"
export HOME=$H XDG_CONFIG_HOME=$H/.config XDG_STATE_HOME=$H/.local/state XDG_CACHE_HOME=$H/.cache XDG_DATA_HOME=$H/.local/share
