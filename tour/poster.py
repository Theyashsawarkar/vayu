"""The scene's thumbnail: its panel, cut from the recording (scene.json poster = {cut: [x, y, w, h], at: seconds}), on the
Vayu tour's design A. Writes out/poster.webp. Vayu's own tour keeps the poster it was given."""
import subprocess, urllib.parse
from scene import R, O, S
p = S.get("poster")
if p:
    x, y, w, h = p["cut"]
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-ss", str(p["at"]), "-i", str(O / "raw.mkv"), "-frames:v", "1",
                    "-vf", f"crop={w}:{h}:{x}:{y}", str(O / "poster-cut.png")], check=True)
    it = S.get("intro", {})
    url = "file://" + str(R / "poster.html") + "?" + urllib.parse.urlencode(
        {"logo": "file://" + it.get("logo", ""), "name": it.get("name", ""), "tag": it.get("tag", ""), "cut": "file://" + str(O / "poster-cut.png")})
    subprocess.run(["timeout", "120", "chromium", "--headless=new", "--user-data-dir=" + str(O / "chromium"), "--disable-gpu", "--hide-scrollbars", "--allow-file-access-from-files",
                    "--window-size=1920,1080", "--virtual-time-budget=3000", f"--screenshot={O / 'poster.png'}", url], stderr=subprocess.DEVNULL, check=True)
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(O / "poster.png"), "-q:v", "84", str(O / "poster.webp")], check=True)
