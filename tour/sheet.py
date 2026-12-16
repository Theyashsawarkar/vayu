"""Contact sheet of the stills, 4 across, for checking a pass at a glance."""
import subprocess, sys
from pathlib import Path
from scene import O
names = [n for n in sys.argv[2:] if (O / f"{n}.png").exists()]
args, f = [], []
for i, n in enumerate(names):
    args += ["-i", str(O / f"{n}.png")]; f.append(f"[{i}]scale=640:-1[s{i}]")
lay = "|".join(f"{(i % 4) * 640}_{(i // 4) * 360}" for i in range(len(names)))
f.append("".join(f"[s{i}]" for i in range(len(names))) + f"xstack=inputs={len(names)}:layout={lay}:fill=black")
subprocess.run(["ffmpeg", "-v", "error", "-y", *args, "-filter_complex", ";".join(f), str(O / sys.argv[1])], check=True)
print(names)
