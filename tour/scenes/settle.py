"""settle.py <geom> <before.png> [timeout]: wait until the screen region differs from `before` (a key took effect) and
then holds still (two grabs alike), so a scene marks a step when it shows, however slow the machine is."""
import subprocess, sys, time
from io import BytesIO
from PIL import Image, ImageChops, ImageStat
geom, before = sys.argv[1], sys.argv[2]; limit = time.time() + float(sys.argv[3] if len(sys.argv) > 3 else 15)
def grab():
    out = subprocess.run(["grim", "-g", geom, "-t", "ppm", "-"], capture_output=True).stdout
    return Image.open(BytesIO(out)).convert("L").resize((240, 135))
def diff(a, b): return ImageStat.Stat(ImageChops.difference(a, b)).mean[0]
b = Image.open(before).convert("L").resize((240, 135)); prev = None
while time.time() < limit:
    cur = grab()
    if diff(cur, b) > 0.25 and prev is not None and diff(cur, prev) < 0.12:
        sys.exit(0)
    prev = cur; time.sleep(0.25)
sys.exit(1)
