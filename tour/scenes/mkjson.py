"""Write a tool scene's scene.json (the kendra shape: glide in on the panel, its chapters, glide out, cards on M82).
Usage from Python: J(name, main, chapters, tag, out_at, poster_at, rect, to, scale, inat)."""
import json, os
D = os.path.dirname(os.path.abspath(__file__))
def J(name, main, chapters, tag, out_at, poster_at, rect=(240, 152, 1440, 816), to=(200, 132, 1520), scale=1.6, inat=4.2, cmd=None):
    S = {"main": main, "panel_scale": scale, "chapters": chapters,
         "intro": {"logo": f"/home/yash/personal/{name}/assets/logo.svg", "name": name, "tag": tag},
         "outro": {"logo": f"/home/yash/personal/{name}/assets/logo.svg", "line": "Part of Vayu. One line installs it.",
                   "cmd": cmd or f"kosha install {name}", "url": f"{name}.theyashsawarkar.dev"},
         "cards_on": "wallpaper", "poster": {"cut": list(rect), "at": poster_at},
         "camera": {"moves": [{"at": inat, "dur": 1.8, "to": list(to)}, {"at": out_at, "dur": 1.6, "to": [0, 0, 1920]}],
                    "spot": {"rect": list(rect), "radius": 44, "strength": 0.85}}}
    json.dump(S, open(f"{D}/{name}/scene.json", "w"), indent=1, ensure_ascii=False)
