#!/usr/bin/env python3
"""Renders the Vayu boot logo animation into the PNG frames the Plymouth
theme plays (splash/theme/). Re-run after changing the logo or the timing,
and commit the frames with it:

    splash/make-frames.py

The logo is read from assets/logo/vayu-logo.svg (the one used everywhere
else), so the splash can't drift from it. The intro is the motion of
assets/logo/vayu-logo-animated.svg, frame for frame:

  intro-NNN.png  the two glass triangles weave themselves in (the upward
                 one first, the downward one 0.5 s later), the smoke core
                 settles, then यं rises into place (played once, 2.5 s)
  logo.png       the finished logo, shown under every glow frame
  glow-NNN.png   a soft light circling each triangle, half a turn apart,
                 passing under the crossings like the strokes do (looped)

Needs rsvg-convert (librsvg). The frames are transparent; vayu.script
paints the black background and centres them. Dash lengths are computed
here from the path geometry rather than with SVG's pathLength, so the
result doesn't depend on the renderer.
"""
import math
import os
import re
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
LOGO = os.path.join(HERE, "..", "assets", "logo", "vayu-logo.svg")

FPS = 25
# Pixel size of a frame on a 1080-pixel-high screen (vayu.script scales the
# frames to other heights). The mark fills ~75% of its 200-unit viewBox.
SIZE = 280

# Timing, in seconds, as in vayu-logo-animated.svg.
EASE = (.65, 0, .35, 1)          # the house curve (slow in, slow out)
UP_START, DOWN_START, DRAW_DUR = 0.0, 0.5, 1.5
CORE_START, CORE_DUR = 1.0, 1.0  # fades in from scale .8
YAM_START, YAM_DUR = 1.5, 1.0    # fades in, rising 8 units
INTRO_END = 2.5
GLOW_PERIOD = 4.0                # one turn round a triangle
GLOW_LEN = 0.14                  # fraction of a triangle lit at once
GLOW_OPACITY = 0.55


def path_length(d):
    """Length of a path made of absolute M/L/Q/Z commands (the logo's)."""
    tokens = re.findall(r"[MLQZ]|-?\d*\.?\d+", d)
    total, x, y, sx, sy, i, cmd = 0.0, 0.0, 0.0, 0.0, 0.0, 0, None
    while i < len(tokens):
        if tokens[i].isalpha():
            cmd = tokens[i]
            i += 1
        nums = lambda n: [float(t) for t in tokens[i:i + n]]
        if cmd == "M":
            x, y = nums(2); sx, sy = x, y; i += 2
        elif cmd == "L":
            nx, ny = nums(2); i += 2
            total += math.hypot(nx - x, ny - y); x, y = nx, ny
        elif cmd == "Q":
            cx, cy, nx, ny = nums(4); i += 4
            px, py = x, y
            for k in range(1, 101):
                t = k / 100; mt = 1 - t
                bx = mt * mt * x + 2 * mt * t * cx + t * t * nx
                by = mt * mt * y + 2 * mt * t * cy + t * t * ny
                total += math.hypot(bx - px, by - py); px, py = bx, by
            x, y = nx, ny
        elif cmd == "Z":
            total += math.hypot(sx - x, sy - y); x, y = sx, sy
            cmd = None
    return total


def bezier(x1, y1, x2, y2):
    """CSS cubic-bezier() easing as a function of progress 0..1."""
    def f(p):
        if p <= 0 or p >= 1:
            return min(max(p, 0.0), 1.0)
        lo, hi = 0.0, 1.0
        for _ in range(40):  # solve x(t) = p by bisection
            t = (lo + hi) / 2
            x = 3 * (1 - t)**2 * t * x1 + 3 * (1 - t) * t * t * x2 + t**3
            lo, hi = (t, hi) if x < p else (lo, t)
        t = (lo + hi) / 2
        return 3 * (1 - t)**2 * t * y1 + 3 * (1 - t) * t * t * y2 + t**3
    return f


ease = bezier(*EASE)


def progress(t, start, dur):
    return ease(min(max((t - start) / dur, 0.0), 1.0))


with open(LOGO) as f:
    SOURCE = f.read()
OPEN = re.search(r"<svg[^>]*>", SOURCE).group(0)
DEFS = re.search(r"<defs>.*?</defs>", SOURCE, re.S).group(0)
BODY = SOURCE[SOURCE.index("</defs>") + len("</defs>"):SOURCE.rindex("</svg>")]
D = {c: re.search(rf'class="{c}" d="([^"]+)"', SOURCE).group(1) for c in ("bu", "bd")}
LEN = {c: path_length(d) for c, d in D.items()}


def with_size(svg_open):
    svg_open = re.sub(r'\swidth="[^"]*"', f' width="{SIZE}"', svg_open)
    return re.sub(r'\sheight="[^"]*"', f' height="{SIZE}"', svg_open)


def dashed(text, cls, drawn):
    """Show only the first `drawn` fraction of every `cls` path (the stroke
    and the matching cut in the other triangle's mask, so the weave grows
    with the line, as in the animated SVG)."""
    if drawn >= 1:
        return text
    n = LEN[cls]
    dash = f' stroke-dasharray="{max(drawn * n, 0.001):.3f} {n * 2:.3f}"'
    if drawn <= 0:
        dash += ' stroke-opacity="0"'
    return text.replace(f'class="{cls}" ', f'class="{cls}"{dash} ')


def intro_frame(t):
    up = progress(t, UP_START, DRAW_DUR)
    down = progress(t, DOWN_START, DRAW_DUR)
    core = progress(t, CORE_START, CORE_DUR)
    yam = progress(t, YAM_START, YAM_DUR)
    defs = dashed(dashed(DEFS, "bu", up), "bd", down)
    body = dashed(dashed(BODY, "bu", up), "bd", down)
    s = 0.8 + 0.2 * core
    body = body.replace('class="core" ', f'class="core" opacity="{core:.3f}" '
                        f'transform="translate(100 100) scale({s:.4f}) translate(-100 -100)" ')
    body = body.replace('class="yam" ', f'class="yam" opacity="{yam:.3f}" '
                        f'transform="translate(0 {8 * (1 - yam):.3f})" ')
    return with_size(OPEN) + defs + body + "</svg>"


def glow_frame(t):
    """A short white highlight on each triangle's stroke, at constant speed
    so the loop has no seam, under the same masks as the strokes."""
    p = t / GLOW_PERIOD
    body = ""
    for cls, mask, phase in (("bu", "mu", 0.0), ("bd", "md", 0.5)):
        n = LEN[cls]
        offset = -((p + phase) % 1.0) * n
        body += (f'<g mask="url(#{mask})"><path d="{D[cls]}" stroke="#fff" stroke-width="7" '
                 f'stroke-opacity="{GLOW_OPACITY}" stroke-dasharray="{GLOW_LEN * n:.3f} {n:.3f}" '
                 f'stroke-dashoffset="{offset:.3f}"/></g>')
    return with_size(OPEN) + DEFS + body + "</svg>"


def render(svg_text, out):
    with tempfile.NamedTemporaryFile("w", suffix=".svg", delete=False) as f:
        f.write(svg_text)
    try:
        subprocess.run(["rsvg-convert", f.name, "-o", out], check=True)
    finally:
        os.unlink(f.name)


def main():
    out = os.path.join(HERE, "theme")
    os.makedirs(out, exist_ok=True)
    for name in os.listdir(out):
        if re.fullmatch(r"(intro|glow)-\d{3}\.png|logo\.png", name):
            os.unlink(os.path.join(out, name))
    intro = round(INTRO_END * FPS)
    glow = round(GLOW_PERIOD * FPS)
    for n in range(intro):
        render(intro_frame(n / FPS), f"{out}/intro-{n:03d}.png")
    render(intro_frame(INTRO_END), f"{out}/logo.png")
    for n in range(glow):
        render(glow_frame(n / FPS), f"{out}/glow-{n:03d}.png")
    print(f"{intro} intro + {glow} glow frames, {SIZE}x{SIZE}, in {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
