"""Put a scene's tour on its tool's site: copy tour.webm, tour.mp4 and poster.webp to <repo>/assets/tour/ and write the
chapters (times in the finished video) into <repo>/site.toml's [tour], which scripts/build-site.py reads."""
import re, shutil, sys
from pathlib import Path
from scene import O, S, CHAPTERS, MAIN_AT, OUTRO_AT, LEN
repo = Path(sys.argv[1]).expanduser()
(repo / "assets/tour").mkdir(parents=True, exist_ok=True)
for f in ("tour.webm", "tour.mp4", "poster.webp"):
    shutil.copy(O / f, repo / "assets/tour" / f)
it = S.get("intro", {})
name = it.get("name", "")
def q(s): return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'
chap = [(0, name, "")] + [(round(a + MAIN_AT, 1), t, k) for a, _, t, _, k in CHAPTERS] + [(round(OUTRO_AT, 1), "Install", "")]
names = ", ".join(t.lower() for _, t, _ in chap[1:-1])
toml = [f"\n# the tour on the home page (made by ~/dotfiles/tour: make.sh {S.get('scene', name)} {repo}); times in seconds",
        "[tour]", f"len = {round(LEN)}", f"label = {q(f'A {round(LEN)} second tour of {name}: {names}')}"]
for t, n, k in chap:
    keys = ", ".join(q(x) for x in k.split(",") if x)
    toml += ["", "[[tour.chapters]]", f"t = {t}", f"name = {q(n)}", f"keys = [{keys}]"]
site = repo / "site.toml"
text = site.read_text()
text = re.split(r"\n# the tour on the home page \(made by", text)[0].rstrip("\n") + "\n"
site.write_text(text + "\n".join(toml) + "\n")
print("published to", repo, "(", len(chap), "chapters )")
