"""Turn a take's marks into scene.json's raw times. scenes/<name>/scene.tpl.json is scene.json with every time written
as [mark, offset] (or a number, kept); the marks (out/marks: name, wall time) are placed in the recording from its end:
raw(m) = duration - (t_end - t_m), the recorder being stopped right after the scene's last mark ("end")."""
import json, subprocess, sys
from pathlib import Path
name = sys.argv[1]; SD = Path(__file__).parent / "scenes" / name; O = SD / "out"
marks = {}
for ln in (O / "marks").read_text().split("\n"):
    if ln.strip():
        k, t = ln.split(); marks[k] = float(t)
dur = float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", str(O / "raw.mkv")],
                           capture_output=True, text=True).stdout)
end = marks["end"]
def raw(v):
    if isinstance(v, list) and len(v) == 2 and isinstance(v[0], str):
        return round(dur - (end - marks[v[0]]) + v[1], 2)
    return v
t = json.loads((SD / "scene.tpl.json").read_text())
t["main"] = min(round(dur - 0.15, 2), raw(t["main"])) if isinstance(t.get("main"), list) else round(dur - 0.15, 2)
for c in t["chapters"]:
    c[0], c[1] = raw(c[0]), raw(c[1])
for m in t.get("camera", {}).get("moves", []):
    m["at"] = raw(m["at"])
if "poster" in t: t["poster"]["at"] = raw(t["poster"]["at"])
(SD / "scene.json").write_text(json.dumps(t, indent=1, ensure_ascii=False))
print(name, "dur", dur, {k: round(dur - (end - v), 2) for k, v in marks.items()})
