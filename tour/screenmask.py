"""The floating screen's rounded mask (white inside) and its hairline frame (rgba), 1824x1026, corner radius 26."""
import numpy as np, subprocess
from pathlib import Path
W, H, R = 1824, 1026, 26
y, x = np.mgrid[0:H, 0:W] + 0.5
dx = np.maximum(np.abs(x - W / 2) - (W / 2 - R), 0); dy = np.maximum(np.abs(y - H / 2) - (H / 2 - R), 0)
d = np.hypot(dx, dy) - R                                  # signed distance to the rounded edge (negative inside)
inside = np.clip(0.5 - d, 0, 1)
ring = np.clip(1 - np.abs(d + 1.0) / 1.0, 0, 1)            # a ~1.5 px line just inside the edge
top = np.clip(1 - y / 140, 0, 1)                           # brighter along the top edge (the lit edge)
from scene import O, B
O = B
def save(a, name, fmt):
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "rawvideo", "-pix_fmt", fmt, "-s", f"{W}x{H}", "-i", "-", str(O / name)], input=a.tobytes(), check=True)
save((inside * 255).astype(np.uint8), "screen-mask.png", "gray")
a = (ring * (0.20 + 0.22 * top) * 255).astype(np.uint8)
save(np.dstack([np.full_like(a, 255)] * 3 + [a]), "screen-frame.png", "rgba")
