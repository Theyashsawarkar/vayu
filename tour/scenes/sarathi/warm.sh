# off camera: Sārathi's demo copy (fakes/sarathi/up.sh: a throwaway Postgres, a made-up home with no AI keys, its own
# port, made-up data), started inside this private session, and its dashboard drawn and parked in the scratchpad
. "$R/scenes/lib.sh"
bash "$R/fakes/sarathi/up.sh" "$R" > "$O/sarathi-up.log" 2>&1 || { echo "sarathi demo did not start (see sarathi-up.log)" >> "$O/marks.err"; exit 1; }
swaymsg -q 'for_window [app_id="(?i)chrom"] "floating enable, resize set 1560 900, move position 180 150"'
page() { swaymsg -q "exec chromium --ozone-platform=wayland --user-data-dir=$R/state/sarathi-chrome --no-first-run --no-default-browser-check --disable-gpu --password-store=basic --hide-crash-restore-bubble --force-dark-mode --app=http://127.0.0.1:4399/$1"; }
page kuruksetra; waitfor "painted '(?i)chrom' 3000" 60; pause 4
swaymsg -q '[app_id="(?i)chrom"] move scratchpad'
