#!/bin/bash
# Volume OSD helper: adjusts, or toggles mute on, the default sink, then
# fires a progress-bar-style mako notification. Used by both the
# XF86Audio* keybindings and the waybar pulseaudio module (click/scroll).
#
# This can fire in rapid bursts (e.g. a touchpad's smooth-scroll deltas
# outrunning waybar's smooth-scrolling-threshold debounce) -- confirmed by
# forcing 30 concurrent "+5%" calls, which raced pactl's own relative-volume
# math and drove the sink to 1494%. Two defenses against that:
#   1. flock serializes read-current -> compute-target -> apply, so
#      concurrent calls stack correctly instead of racing on a stale read.
#   2. The target is clamped to 0-100 ourselves -- pactl's relative "+N%"
#      does NOT clamp on its own, so without this a burst can genuinely
#      overdrive well past 100%.
LOCK="${XDG_RUNTIME_DIR:-/tmp}/volume_osd.lock"

# Fast path (2026-11-28): Vyom already follows the volume (vyom/live.py), so
# one call does the step, the clamp, the unmute and the slider, without the
# ~11 processes below (40-80 ms a press; now ~5 ms, the slider first). Vyom
# serialises bursts itself. The rest of this script runs only when Vyom
# isn't running or doesn't know the volume (no sound server).
case "$1" in
    mute-toggle | [+-][0-9]*%)
        [ "$(busctl --user --auto-start=no call dev.vayu.Vyom /dev/vayu/Vyom/Osd dev.vayu.Vyom.Osd \
            Step s "volume ${1%\%}" 2>/dev/null)" = "b true" ] && exit 0 ;;
esac

# Standard symbolic icon names, not file paths (2026-11-24): akashvani, the
# notification server, draws volume/brightness as an OSD slider and colours
# it by the icon's name (audio-volume-* blue, display-brightness yellow); a
# path showed a generic "N" and a plain white bar. A different icon per
# range, like the bar's battery icons.
volume_icon() {
    local pct="$1"
    if [ "$pct" -eq 0 ]; then
        echo "audio-volume-muted"
    elif [ "$pct" -lt 34 ]; then
        echo "audio-volume-low"
    elif [ "$pct" -lt 67 ]; then
        echo "audio-volume-medium"
    else
        echo "audio-volume-high"
    fi
}

# One replacing OSD (the synchronous hint); no app name of its own, so
# volume and brightness share one slot (akashvani replaces per app).
osd() { notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -h int:value:"$1" -i "$2" "Volume" "$3"; }

adjust_volume() {
    # $1 like "+5%" or "-5%" (as passed by sway/waybar bindings)
    (
        flock -x 9
        current=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -Po '\d+(?=%)' | head -n 1)
        [ -z "$current" ] && current=100
        delta="${1%%%}"
        delta="${delta#+}"
        target=$((current + delta))
        [ "$target" -lt 0 ] && target=0
        [ "$target" -gt 100 ] && target=100
        pactl set-sink-volume @DEFAULT_SINK@ "${target}%"
        # Scrolling/pressing down to exactly 0% also sets the real
        # PulseAudio mute flag now, not just the number -- 0% and muted
        # are the same silence to the ear, so make them the same state,
        # not two states that happen to sound identical. This is also
        # the only reliable way waybar's own bar icon shows a muted
        # look at 0%: tried giving format-icons its own 0%-only
        # threshold entry first ({"icon":...,"max":0}), documented as
        # supported in waybar's own man page and source -- confirmed
        # directly, ASCII-dumping the actual rendered pixels rather than
        # trusting color-based sampling again after it misled the
        # previous two attempts, that this waybar build (v0.15.0) simply
        # doesn't render *any* icon via that threshold-object form for
        # the regular (non-muted) format string, even though the plain
        # array it replaced worked fine -- a real bug/incompatibility in
        # this specific version, not a config mistake. This sidesteps it
        # entirely by reusing format-muted, which was already proven
        # working the whole time.
        if [ "$target" -eq 0 ]; then
            pactl set-sink-mute @DEFAULT_SINK@ 1
        else
            pactl set-sink-mute @DEFAULT_SINK@ 0
        fi
    ) 9>"$LOCK"
}

if [ "$1" = "mute-toggle" ]; then
    pactl set-sink-mute @DEFAULT_SINK@ toggle
    if pactl get-sink-mute @DEFAULT_SINK@ | grep -q yes; then
        osd 0 "$(volume_icon 0)" "Muted"
    else
        percentage=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -Po '\d+(?=%)' | head -n 1)
        [ -n "$percentage" ] && osd "$percentage" "$(volume_icon "$percentage")" "${percentage}%"
    fi
    exit 0
fi

# Raising/lowering should always be audible, so drop mute first.
pactl set-sink-mute @DEFAULT_SINK@ 0

adjust_volume "$1"

# Extract the new volume percentage
percentage=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -Po '\d+(?=%)' | head -n 1)

# Fire the notification with a progress bar
[ -n "$percentage" ] && osd "$percentage" "$(volume_icon "$percentage")" "${percentage}%"
