"""A phone app's tour (ekatva, Vāgdevī: fakes/<app>/record.sh records the real app in a headless emulator): turn the
recording into the scene's raw take (fakes/ekatva/phone-raw.py: the phone on the wallpaper) and its marks (seconds into
the recording) into scene.json from scene.tpl.json; then `TOUR_SKIP_RECORD=1 make.sh <scene>`.
   phone-scene.py <scene> <record.sh out dir>     (TOUR_PHONE_START: seconds to cut from the recording's start)"""
import json, subprocess, sys
from pathlib import Path
R = Path(__file__).resolve().parent.parent; SD = R / "scenes" / sys.argv[1]; src = Path(sys.argv[2])
O = SD / "out"; O.mkdir(exist_ok=True)
m = {k: float(v) for k, v in (ln.split() for ln in (src / "marks").read_text().split("\n") if ln.strip())}
# the take starts on home (TOUR_PHONE_START s into the recording: before it, the app opening behind the black screen lock)
start = float(__import__("os").environ.get("TOUR_PHONE_START", "0"))
subprocess.run(["ffmpeg", "-v", "error", "-y", "-ss", str(start), "-i", str(src / "phone.mp4"), "-vf", "tpad=stop_mode=clone:stop_duration=15",   # (screenrecord adds no frames while the screen is still)
                "-c:v", "libx264", "-crf", "12",
                "-preset", "fast", str(O / "phone-cut.mp4")], check=True)
m = {k: round(v - start, 2) for k, v in m.items()}
subprocess.run([sys.executable, str(R / "fakes/ekatva/phone-raw.py"), str(O / "phone-cut.mp4"), str(O / "raw.mkv"), str(R)], check=True)
dur = float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", str(O / "raw.mkv")],
                           capture_output=True, text=True).stdout)
t = json.loads((SD / "scene.tpl.json").read_text())
raw = lambda v: round(m[v[0]] + v[1], 2) if isinstance(v, list) else v
t["main"] = round(min(dur - 0.15, raw(t["main"])), 2)
for c in t["chapters"]:
    c[0], c[1] = raw(c[0]), raw(c[1])
if "poster" in t: t["poster"]["at"] = raw(t["poster"]["at"])
(SD / "scene.json").write_text(json.dumps(t, indent=1, ensure_ascii=False))
print(sys.argv[1], "scene:", dur, m)
