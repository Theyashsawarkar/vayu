"""The camera: a tool's tour starts on the whole desktop, then glides in until its panel alone fills the frame, and back
out at the end. Rendered frame by frame at sub-pixel precision (ffmpeg's zoom moves in whole pixels, which shakes):
slow-in slow-out moves, a little motion blur only while the camera moves, and a spotlight that blurs and darkens
everything around the panel while it's close, so only the panel holds the eye.

scene.json:  "camera": {"moves": [{"at": 6.0, "dur": 1.6, "to": [x, y, w]}, ...],      (times in the raw recording;
                        "spot": {"rect": [x, y, w, h], "radius": 26, "strength": 0.85}}   desktop pixels; h = w * 9/16)
Writes out/cam.mkv (1824x1026, 60 fps): compose.py uses it in place of raw.mkv. Run with a python that has Pillow.
"""
import math, subprocess, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from PIL import Image, ImageDraw, ImageFilter, ImageChops
from scene import O, S, MAIN

W, H = 1824, 1026                       # the floating screen in the finished video
SW, SH = 1920, 1080                     # the recorded desktop
cam = S["camera"]
moves = cam["moves"]
spot = cam.get("spot")


def ease(u):                            # slow in, slow out: cubic-bezier(.65,0,.35,1), close enough as a smootherstep
    u = max(0.0, min(1.0, u))
    return u * u * u * (u * (u * 6 - 15) + 10)


def view(t):
    """The region of the desktop on screen at time t: (x, y, w), h = w * 9/16, and how close we are (0 whole desktop, 1 in)."""
    cur = (0.0, 0.0, float(SW))
    for m in moves:
        to = tuple(map(float, m["to"]))
        if t <= m["at"]:
            break
        u = ease((t - m["at"]) / m["dur"])
        cur = tuple(a + (b - a) * u for a, b in zip(cur, to))
        if u < 1:
            break
    close = 1 - (cur[2] - min(m["to"][2] for m in moves)) / (SW - min(m["to"][2] for m in moves))
    return cur, max(0.0, min(1.0, close))


dec = subprocess.Popen(["ffmpeg", "-v", "error", "-i", str(O / "raw.mkv"), "-vf", f"fps=60,tpad=stop_mode=clone:stop_duration=4,trim=0:{MAIN},setpts=PTS-STARTPTS",
                        "-f", "rawvideo", "-pix_fmt", "rgb24", "-"], stdout=subprocess.PIPE)
enc = subprocess.Popen(["ffmpeg", "-v", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{W}x{H}", "-r", "60", "-i", "-",
                        "-c:v", "libx264rgb", "-crf", "8", "-preset", "fast", str(O / "cam.mkv")], stdin=subprocess.PIPE)
prev, prev_view, n = None, None, 0
mask, mask_key = None, None
size = SW * SH * 3
while True:
    buf = dec.stdout.read(size)
    if len(buf) < size:
        break
    t = n / 60
    (x, y, w), close = view(t)
    s = w / W                                                           # desktop pixels per screen pixel
    src = Image.frombuffer("RGB", (SW, SH), buf)
    h = w * SH / SW
    if x >= 0 and y >= 0 and x + w <= SW + 1e-6 and y + h <= SH + 1e-6:   # the usual case: a float box, same sub-pixel
        img = src.resize((W, H), Image.BICUBIC, box=(x, y, min(SW, x + w), min(SH, y + h)))     # view, ~4x faster
    else:                                                               # a view past the edge: the old way, padded
        img = src.transform((W, H), Image.AFFINE, (s, 0, x, 0, s, y), Image.BICUBIC, fillcolor=(4, 4, 6))
    if spot and close > 0.001:
        k = close * spot.get("strength", 0.85)
        key = (round(x, 3), round(y, 3), round(w, 3))
        if key != mask_key:                                             # the mask only changes while the camera moves
            rx, ry, rw, rh = spot["rect"]
            box = [(rx - x) / s, (ry - y) / s, (rx + rw - x) / s, (ry + rh - y) / s]
            mask = Image.new("L", (W, H), 0)
            ImageDraw.Draw(mask).rounded_rectangle(box, radius=spot.get("radius", 26) / s, fill=255)
            mask, mask_key = mask.filter(ImageFilter.GaussianBlur(1.2)), key
        # the blurred, dimmed surroundings at a quarter size (a heavy blur hides the difference), scaled back up
        q = img.resize((W // 4, H // 4), Image.BILINEAR).filter(ImageFilter.GaussianBlur((4 + 14 * k) / 4))
        around = q.point(lambda v: int(v * (1 - 0.78 * k))).resize((W, H), Image.BILINEAR)
        img = Image.composite(img, around, mask)
    if prev is not None and prev_view is not None:                    # motion blur, only while the camera moves
        speed = abs(w - prev_view[2]) + abs(x - prev_view[0]) + abs(y - prev_view[1])
        a = min(0.45, speed / 40)
        if a > 0.02:
            img = Image.blend(img, prev, a)
    enc.stdin.write(img.tobytes())
    prev, prev_view, n = img, (x, y, w), n + 1
enc.stdin.close(); enc.wait(); dec.wait()
print("camera:", n, "frames,", round(n / 60, 1), "s")
