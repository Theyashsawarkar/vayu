"""A phone's screen recording as a tour's raw take: the phone (rounded, a thin dark bezel) standing on the M82 wallpaper,
as big as the 1920x1080 frame allows, at 60 fps.   phone-raw.py <phone.mp4> <out raw.mkv> <kit dir>"""
import subprocess, sys, tempfile
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter

src, out, kit = sys.argv[1], sys.argv[2], Path(sys.argv[3])
w, h = map(int, subprocess.run(["ffprobe", "-v", "error", "-select_streams", "v", "-show_entries", "stream=width,height", "-of",
                                "csv=p=0", src], capture_output=True, text=True).stdout.strip().split(","))
H = 1000; W = round(w * H / h) // 2 * 2; B = 12; R = 54                  # screen size, bezel, corner radius
x, y = (1920 - W) // 2, (1080 - H) // 2
tmp = Path(tempfile.mkdtemp(dir=str(kit / "state")))
# the backdrop: the wallpaper, dimmed a little, with the phone's body (bezel and a soft shadow) drawn on it
bg = Image.open(kit / "M82_Galactic_Wind.jpg").convert("RGB").resize((1920, 1080), Image.LANCZOS)
bg = Image.eval(bg, lambda v: int(v * 0.8))
sh = Image.new("L", (1920, 1080), 0)
ImageDraw.Draw(sh).rounded_rectangle([x - B, y - B + 24, x + W + B, y + H + B + 24], radius=R + B, fill=170)
bg.paste((0, 0, 0), (0, 0), sh.filter(ImageFilter.GaussianBlur(30)))
ImageDraw.Draw(bg).rounded_rectangle([x - B, y - B, x + W + B, y + H + B], radius=R + B, fill=(14, 14, 17), outline=(70, 70, 78), width=2)
bg.save(tmp / "bg.png")
m = Image.new("L", (W * 3, H * 3), 0)
ImageDraw.Draw(m).rounded_rectangle([0, 0, W * 3 - 1, H * 3 - 1], radius=R * 3, fill=255)
m.resize((W, H), Image.LANCZOS).save(tmp / "mask.png")
subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", src, "-i", str(tmp / "bg.png"), "-i", str(tmp / "mask.png"), "-filter_complex",
                f"[0]fps=60,scale={W}:{H}:flags=lanczos,format=rgba[s];[2]format=gray[m];[s][m]alphamerge[sm];"
                f"[1]loop=loop=-1:size=1,fps=60[b];[b][sm]overlay={x}:{y}:shortest=1,format=rgb24",
                "-c:v", "libx264rgb", "-crf", "8", "-preset", "ultrafast", out], check=True)
print(out, W, H)
