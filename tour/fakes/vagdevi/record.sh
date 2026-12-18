#!/usr/bin/env bash
# Vāgdevī's tour: the real app in a headless Android emulator (read-only AVD, its own port, the host GPU), recording its
# screen: Discover, a public-domain book kept and opened, pages turned, a word looked up. No account, no personal data:
# the books come from Project Gutenberg's public catalogue.
#   record.sh <x86_64 apk> <out dir> [avd]  ->  <out>/phone.mp4 and <out>/marks (seconds into the recording)
# The release APK carries arm64 libraries only; for the emulator build one for x86_64:
#   cd apps/mobile/android && ANDROID_HOME=~/Android/Sdk ./gradlew assembleRelease -PreactNativeArchitectures=x86_64
set -euo pipefail
apk=${1:?x86_64 apk}; out=${2:?out dir}
sdk=${ANDROID_HOME:-$HOME/Android/Sdk}
avd=${3:-$("$sdk/emulator/emulator" -list-avds | head -1)}
pkg=io.github.theyashsawarkar.vagdevi
port=5588
here=$(cd "$(dirname "$0")" && pwd)
A() { "$sdk/platform-tools/adb" -s emulator-$port "$@"; }
tap() { A shell input tap "$1" "$2"; }
# wait for this text or label on screen (uiautomator; up to $2 s)
see() { for _ in $(seq "${2:-20}"); do
    [ -n "$(A exec-out uiautomator dump /dev/tty 2>/dev/null | python3 "$here/../ekatva/ui.py" "$1")" ] && return 0; sleep 1; done
  echo "no '$1' on screen" >&2; return 1; }
tap_ui() { local xy; xy=$(A exec-out uiautomator dump /dev/tty 2>/dev/null | python3 "$here/../ekatva/ui.py" "$1")
  # shellcheck disable=SC2086
  [ -n "$xy" ] && A shell input tap $xy; }
mkdir -p "$out"; : > "$out/marks"
emu=
cleanup() { A emu kill >/dev/null 2>&1 || true; [ -n "$emu" ] && { sleep 3; kill "$emu" 2>/dev/null || true; }; }
trap cleanup EXIT

"$sdk/emulator/emulator" -avd "$avd" -port $port -no-window -no-audio -no-boot-anim -read-only -no-snapshot \
  -gpu "${TOUR_GPU:-host}" > "$out/emulator.log" 2>&1 & emu=$!
A wait-for-device
until [ "$(A shell getprop sys.boot_completed | tr -d '\r')" = 1 ]; do sleep 2; done
for try in 1 2 3 4 5 6; do
  A wait-for-device; A shell pm path android >/dev/null 2>&1 && A install -r "$apk" >/dev/null && break
  [ $try = 6 ] && { echo "couldn't install $apk"; exit 1; }
  sleep 5
done
A shell cmd uimode night yes >/dev/null          # the app's default: true dark
A shell settings put system screen_off_timeout 1800000
A shell input keyevent KEYCODE_WAKEUP; A shell wm dismiss-keyguard
open_app() { A shell monkey -p $pkg -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; }
# warm once off camera (the first start compiles), then start again on camera
open_app; see 'Find a book' 40; A shell am force-stop $pkg; sleep 2

A shell rm -f /sdcard/tour.mp4
A shell screenrecord --bit-rate 12000000 --time-limit 120 /sdcard/tour.mp4 & rec=$!
t0=$(date +%s.%N); mark() { echo "$1 $(python3 -c "import time; print(round(time.time() - $t0, 2))")" >> "$out/marks"; }
sleep 1.5; mark open; open_app
see 'Find a book' 30; mark library; sleep 2.5
tap 540 2258; mark discover; sleep 4           # Discover: today's pick, Standard Ebooks, Project Gutenberg's most read
# the search box, not a row's place: Discover's rows change every day
tap 540 371; sleep 1; A shell input text 'alice%swonderland'; sleep 0.6; A shell input keyevent KEYCODE_ENTER
mark search; see "Alice's Adventures in Wonderland" 30; sleep 2
tap_ui "^Alice's Adventures in Wonderland"; see 'Keep and read' 20; mark book; sleep 3
tap 540 2149                                    # Keep and read: it downloads, then opens
see 'Got it' 60; mark reader; sleep 3; tap 540 2203; sleep 1.5
mark pages
for _ in 1 2 3 4; do A shell input swipe 950 1300 150 1300 450; sleep 1.6; done
mark word; A shell input motionevent DOWN 750 875; sleep 1.2; A shell input motionevent UP 750 875   # a word's meaning
sleep 5; mark end
A shell pkill -INT screenrecord; wait $rec 2>/dev/null || true
for _ in $(seq 20); do A shell pidof screenrecord >/dev/null 2>&1 || break; sleep 0.5; done; sleep 2
A pull /sdcard/tour.mp4 "$out/phone.mp4" >/dev/null
echo "recorded $out/phone.mp4"
