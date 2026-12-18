"""The scene's title cards (its chapters, the opening and the install card), rendered to transparent PNGs."""
import subprocess, urllib.parse
from pathlib import Path
from scene import R, O, T, S, CHAPTERS, NAME, MORE



def render(name, query, size="1920,1080"):
    url = "file://" + str(R / "card.html") + "?" + urllib.parse.urlencode(query)
    flags = ["--default-background-color=00000000"]       # every card is transparent: they all sit on the video
    subprocess.run(["timeout", "120", "chromium", "--headless=new", "--user-data-dir=" + str(O / "chromium"), "--disable-gpu", "--hide-scrollbars", "--allow-file-access-from-files",
                    *flags, f"--window-size={size}", f"--screenshot={T / name}", url], stderr=subprocess.DEVNULL, check=True)


if __name__ == "__main__":
    for i, (_, _, t, s, k) in enumerate(CHAPTERS):
        render(f"t{i:02d}.png", {"kind": "title", "t": t, "s": s, "k": k})
    it, ot = S.get("intro", {}), S.get("outro", {})
    render("intro.png", {"kind": "intro", **it})
    render("outro.png", {"kind": "outro", **ot})
    render("more.png", {"kind": "more"}); render("more-base.png", {"kind": "more-base"})   # unused by a tool's tour, but compose wants them
    print(sorted(p.name for p in T.iterdir()))
