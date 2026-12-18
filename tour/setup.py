#!/usr/bin/env python3
"""Builds the private config home for the recording: demo waybar, vyom config with the fakes, sway config."""
import json, os, re
from pathlib import Path

R = Path(__file__).parent
H = Path.home()
CFG = R / "cfg"; CFG.mkdir(exist_ok=True)

def link(name, target):
    p = CFG / name
    if p.is_symlink() or p.exists():
        p.unlink() if p.is_symlink() else None
    if not p.exists(): p.symlink_to(target)

link("kitty", H / ".config/kitty")
link("nvim", H / ".config/nvim")
link("qalculate", R / "fakes/tarang/config-home/qalculate")

# ── waybar: the real one, but every module that reads live state shows a demo value ──
wb = CFG / "waybar"; wb.mkdir(exist_ok=True)
for f in ["style.css", "varna.css"]:
    p = wb / f
    if not p.exists(): p.symlink_to(H / "dotfiles/waybar/.config/waybar" / f)
s = (H / "dotfiles/waybar/.config/waybar/config").read_text()
s = re.sub(r"(?m)^\s*//.*$", "", s)
c = json.loads(s); c = c[0] if isinstance(c, list) else c
def demo(text, cls=""):
    j = json.dumps({"text": text, "class": cls, "tooltip": ""}).replace("'", "'\\''")
    return {"exec": f"printf '%s\\n' '{j}'", "return-type": "json", "interval": "once"}
for k in ["custom/docker", "custom/call", "custom/hotspot", "custom/recording", "custom/capslock", "custom/jyoti"]:
    c[k] = demo("")
c["custom/ekatva"] = demo("\U000f011c", "active")
c["custom/notifications"] = demo("\U000f009a", "normal")
c["custom/volume"] = demo("<span size='150%' rise='-2pt' color='#b8c2ff'>\U000f057e</span>  64%", "builtin")
c["modules-right"] = [m for m in c["modules-right"] if m not in ("custom/docker", "custom/call", "custom/hotspot", "custom/recording", "custom/capslock", "custom/jyoti", "bluetooth")]
for k, v in list(c.items()):        # nothing in the bar may start anything on the real desktop
    if isinstance(v, dict):
        for e in [x for x in v if x.startswith("on-")]: v.pop(e)
(wb / "config").write_text(json.dumps(c, indent=1, ensure_ascii=False))

# ── vyom: Vayu's own settings, plus mudra's demo keybindings ──
vy = CFG / "vyom"; vy.mkdir(exist_ok=True)
for f in ("style.css",):                                   # the same look as the real desktop
    p, real = vy / f, H / ".config/vyom" / f
    if real.exists() and not (p.is_symlink() or p.exists()): p.symlink_to(real)
t = (H / "dotfiles/vyom/.config/vyom/config.toml").read_text()
t = re.sub(r"(?ms)^\[plugin\.mudra\].*?(?=^\[|\Z)", "", t)
t += '\n[plugin.mudra]\nsource_command = "cat %s"\n' % (R / "fakes/mudra/kb.json")
# every command and state file the panels' tiles point at in the real home goes to the tour's stand-ins and private
# state instead (vyom itself stays), so toggling a tile on camera never touches the real machine
import re as _re
t = _re.sub(r"~/\.local/bin/(?!vyom\b)", str(R / "fakes/home/bin") + "/", t)
for sub in ("notification-mode/", "ekatva/"):                   # only the tiles' state; the theme's (varna) stays real
    t = t.replace("~/.local/state/" + sub, str(R / "state/home" / sub) + "/")
t = _re.sub(r'(?m)^(\s*)power = ".*"$', r'\1power = "%s"' % (R / "fakes/home/bin/vayu-lock"), t)   # kendra's power button: a no-op

t = t.replace("[plugin.kendra.tile.wallpaper]", "[plugin.kendra.tile.wallpaper]\nimage = \"%s\"" % (R / "M82_Galactic_Wind.jpg"), 1)
(vy / "config.toml").write_text(t)

# ── sway: only Vayu's look; no keys, no exec, nothing that reaches the real session ──
src = (H / "dotfiles/sway/.config/sway/config").read_text().splitlines()
keep = []
block = 0
for line in src:
    st = line.strip()
    if block:
        block += st.count("{") - st.count("}");
        if st.startswith(("blur", "corner_radius", "shadows")) or st == "}": keep.append(line)
        continue
    if st.startswith("layer_effects"):
        keep.append(line); block = 1; continue
    if re.match(r"(default_border|default_floating_border|font |gaps |smart_gaps|corner_radius|shadows|shadow_|blur_|titlebar_|for_window \[app_id=\"\^dev\\\\\.vayu\\\\\.Vyom)", st):
        keep.append(line)
keep += [
    'for_window [app_id="^dev\\.vayu\\.Vyom$"] floating enable, border none, blur enable, corner_radius 28, shadows enable',
    f"output * bg {R/'M82_Galactic_Wind.jpg'} fill",
    'for_window [app_id="^dev\\.vayu\\.Nada$"] floating enable, resize set 1180 720, move position center, blur enable, corner_radius 28, shadows enable',
    # a terminal tool's tour: its own translucent kitty, floating in the middle of the desktop (the camera glides in on it)
    'for_window [app_id="^tour-term$"] floating enable, resize set 1280 760, move position center, blur enable, corner_radius 20, shadows enable',
    'for_window [app_id="^io\\.github\\.theyashsawarkar\\.(Dvarapala|Pramana)$"] floating enable, move position center, blur enable, corner_radius 28, shadows enable',
    'for_window [app_id="^dev\\.vayu\\.Drishya$"] floating enable, resize set 80 ppt 80 ppt, move position center, blur enable, corner_radius 28, shadows enable',
    'for_window [app_id="^tour-app$"] floating enable, move position center, blur enable, corner_radius 20, shadows enable',
    "output HEADLESS-1 resolution 1920x1080 scale 1",
    f"include {H}/.local/state/varna/sway.conf",
    "seat * hide_cursor 1",
]
(R / "sway.conf").write_text("\n".join(keep) + "\n")
print("ok")
print("\n".join(keep))
