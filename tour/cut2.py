"""Cut each panel from its solo shot: diff against the empty desktop (same wallpaper, nothing open), bbox, rounded alpha."""
import subprocess, numpy as np
from pathlib import Path
from scene import O, B
def load(p):
    raw = subprocess.run(["ffmpeg", "-v", "error", "-i", str(p), "-f", "rawvideo", "-pix_fmt", "rgb24", "-"], capture_output=True).stdout
    return np.frombuffer(raw, np.uint8).reshape(1080, 1920, 3)
base = load(O / "solo-empty.png").astype(int)
for n in ["dvara", "nada", "nada-library", "kendra", "tarang", "setu", "notifications", "history", "smriti", "mudra", "bhava", "ganit"]:
    f = load(O / f"solo-{n}.png"); d = np.abs(f.astype(int) - base).sum(2) > 40; d[:46] = False
    rows = np.where(d.sum(1) > 30)[0]; cols = np.where(d.sum(0) > 30)[0]
    y0, y1, x0, x1 = rows.min(), rows.max(), cols.min(), cols.max()
    c = np.ascontiguousarray(f[y0:y1 + 1, x0:x1 + 1]); h, w = c.shape[:2]
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{w}x{h}", "-i", "-", str(O / f"cut-{n}.png")], input=c.tobytes(), check=True)
    print(n, x0, y0, w, h)
