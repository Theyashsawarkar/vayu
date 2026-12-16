"""Cut the final tour: opening card -> the recording with a title per chapter -> "only the start" -> install card."""
import subprocess, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from scene import CHAPTERS, T, O, B, S, MAIN, MORE as HAS_MORE, INTRO, MORE_LEN as MORE, OUTRO, X, MAIN_AT
# a tool's tour shows the part of the desktop around its panel (scene.json crop = [x, y, w, h], recorded at 1920x1080:
# any output scale is too slow to capture live here), enlarged to the floating screen, so the panel fills the frame
CROP = "crop={2}:{3}:{0}:{1},".format(*S["crop"]) if S.get("crop") else ""

inputs = ["-i", str(O / ("cam.mkv" if S.get("camera") else "raw.mkv"))]      # a tool's tour: the camera's cut (camera.py)
for i in range(len(CHAPTERS)):
    inputs += ["-loop", "1", "-framerate", "60", "-t", "8", "-i", str(T / f"t{i:02d}.png")]
k = 1 + len(CHAPTERS)
inputs += ["-loop", "1", "-framerate", "60", "-t", str(INTRO), "-i", str(T / "intro.png"),
           "-loop", "1", "-framerate", "60", "-t", str(MORE), "-i", str(T / "more-base.png"),
           "-loop", "1", "-framerate", "60", "-t", str(OUTRO), "-i", str(T / "outro.png"),
           "-loop", "1", "-framerate", "60", "-t", str(MORE), "-i", str(T / "more.png"),
           "-i", str(O / "score.wav"),
           "-loop", "1", "-framerate", "60", "-t", str(INTRO + MORE + OUTRO), "-i", str(O / "desk0.png"),
           "-loop", "1", "-framerate", "60", "-t", str(MAIN), "-i", str(O / "desk0.png"),
           "-loop", "1", "-framerate", "60", "-t", str(MAIN), "-i", str(B / "screen-mask.png"),
           "-loop", "1", "-framerate", "60", "-t", str(MAIN), "-i", str(B / "screen-frame.png")]

# the desktop as a floating screen: inset 2.5% with its own rounded corners and a hairline, over the same blurred
# desktop the cards sit on, so the page's rounded frame never cuts into the bar or a window
f = [f"[0]fps=60,trim=0:{MAIN},setpts=PTS-STARTPTS,{CROP}scale=1824:1026:flags=lanczos,format=rgba[scr]",
     f"[{k+7}]format=gray[smask]", "[scr][smask]alphamerge[scrm]",
     f"[{k+6}]{CROP}scale=1920:1080,gblur=sigma=14,eq=brightness=-0.16:saturation=0.9,format=rgba[sbg]",
     "[sbg][scrm]overlay=48:27:shortest=1[s1]", f"[{k+8}]format=rgba[sfr]",
     "[s1][sfr]overlay=48:27:shortest=1,format=yuv420p[m0]"]
cur = "m0"
for i, (a, b, *_rest) in enumerate(CHAPTERS):
    d = b - a
    # the card rises a little and fades in, then fades out
    f.append(f"[{i+1}]format=rgba,trim=0:{d},fade=in:st=0:d=0.45:alpha=1,fade=out:st={d-0.45}:d=0.45:alpha=1,setpts=PTS-STARTPTS+{a}/TB[t{i}]")
    f.append(f"[{cur}][t{i}]overlay=x=26:y='-22+if(lt(t-{a},0.45),24*(1-(t-{a})/0.45),0)':eof_action=pass:enable='between(t,{a},{b})'[m{i+1}]")
    cur = f"m{i+1}"
# opening and install cards: still (a zoom moved them in whole-pixel steps, which shook);
# the hook: its 21 tool icons rise into place one after another, each cut from the finished card
# the cards sit on the desktop itself: its first frame, blurred and dimmed (the opening then pulls into focus as the
# tour starts; at the end the windows dissolve away into the same blurred desktop)
f.append(f"[{k+5}]{CROP}scale=1920:1080,gblur=sigma=14,eq=brightness=-0.16:saturation=0.9,format=yuv420p,split=3[d1][d2][d3]")
f.append(f"[d1]trim=0:{INTRO},setpts=PTS-STARTPTS[di]")
f.append(f"[d2]trim=0:{MORE},setpts=PTS-STARTPTS[dm]")
f.append(f"[d3]trim=0:{OUTRO},setpts=PTS-STARTPTS[do]")
f.append(f"[{k}]format=rgba,fade=in:st=0.25:d=0.7:alpha=1[ci]")
f.append(f"[di][ci]overlay=shortest=1,format=yuv420p[intro]")
f.append(f"[{k+2}]format=rgba,fade=in:st=0.1:d=0.6:alpha=1[co]")
f.append(f"[do][co]overlay=shortest=1,format=yuv420p[outro]")
f.append(f"[{k+1}]format=rgba,fade=in:st=0.1:d=0.5:alpha=1[cm]")
f.append(f"[dm][cm]overlay=shortest=1,format=yuv420p[mb]")
prev = "mb"
for i in range(21):
    x, y = 591 + (i % 7) * 106, 356 + (i // 7) * 106      # each 84 px tile with 9 px of its shadow, nothing of its neighbours
    st = 0.35 + i * 0.07
    f.append(f"[{k+3}]crop=102:102:{x}:{y},format=rgba,fade=in:st={st}:d=0.45:alpha=1[ic{i}]")
    f.append(f"[{prev}][ic{i}]overlay=x={x}:y='{y}+if(lt(t,{st}+0.5),max(0,18*(1-(t-{st})/0.5)),0)':shortest=1[mb{i}]")
    prev = f"mb{i}"
f.append(f"[{prev}]format=yuv420p[more]")
f.append(f"[intro][{cur}]xfade=transition=fade:duration={X}:offset={INTRO-X}[a]")
off1 = INTRO - X + MAIN - X
if HAS_MORE:
    f.append(f"[a][more]xfade=transition=fade:duration={X}:offset={off1}[b]")
    off2 = off1 + MORE - X
else:                                   # a tool's tour: straight from the recording to the install card
    f.append("[more]nullsink"); f.append("[a]null[b]")
    off2 = off1
f.append(f"[b][outro]xfade=transition=fade:duration={X}:offset={off2},fade=out:st={off2 + OUTRO - 0.8}:d=0.8[v]")

master = O / "tour-master.mkv"
subprocess.run(["ffmpeg", "-v", "error", "-y", *inputs, "-filter_complex", ";".join(f), "-map", "[v]", "-map", f"{k+4}:a", "-c:a", "pcm_s16le", "-shortest",
                "-c:v", "libx264", "-crf", "12", "-preset", "medium", "-pix_fmt", "yuv420p", str(master)], check=True)
dur = float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", str(master)],
                           capture_output=True, text=True).stdout)
print("master", round(dur, 2), "s; the recording starts at", MAIN_AT)
