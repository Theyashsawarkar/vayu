"""The scene being made (SCENE=<name>, default vayu): its folder, its settings (scenes/<name>/scene.json) and timings."""
import json, os
from pathlib import Path
R = Path(__file__).resolve().parent
NAME = os.environ.get("SCENE", "vayu")
SD = R / "scenes" / NAME
O = SD / "out"; O.mkdir(parents=True, exist_ok=True)
T = SD / "titles"; T.mkdir(exist_ok=True)
B = R / "build"; B.mkdir(exist_ok=True)              # shared pieces: the screen's mask and frame
S = json.loads((SD / "scene.json").read_text())
CHAPTERS = [tuple(c) for c in S["chapters"]]            # start, end (in the raw recording), title, line, keys
MAIN = S["main"]                                       # seconds of the recording used
MORE = bool(S.get("more"))                             # Vayu's "this was only the start" card
INTRO, MORE_LEN, OUTRO, X = 3.2, 4.6, 4.4, 0.6
MAIN_AT = INTRO - X                                    # where the recording starts in the finished video
MORE_AT = MAIN_AT + MAIN - X
OUTRO_AT = MORE_AT + (MORE_LEN - X if MORE else 0)
LEN = OUTRO_AT + OUTRO
