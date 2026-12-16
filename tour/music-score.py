"""The tour's soundtrack, synthesized here (no samples, no one else's music): wind, a warm pad, a plucked figure
and a soft pulse, timed to the video. Writes score.wav (48 kHz stereo). Run with the scratch venv's python (numpy)."""
import numpy as np, wave
from pathlib import Path

SR = 48000
import sys
sys.path.insert(0, str(Path(__file__).parent))
from scene import LEN, MAIN_AT as INTRO_END, MORE_AT, OUTRO_AT, O as SCENE_OUT
BPM = 84; BEAT = 60 / BPM; BAR = 4 * BEAT
rng = np.random.default_rng(7)
t = np.arange(int(LEN * SR)) / SR
L = np.zeros_like(t); Rr = np.zeros_like(t)

def env(x, a, r):                      # attack/release envelope over an array of times since note start
    return np.clip(x / a, 0, 1) * np.exp(-np.maximum(x, 0) / r)

def onepole(x, a):                     # a soft low-pass
    y = np.empty_like(x); acc = 0.0
    for i in range(len(x)):
        acc += a * (x[i] - acc); y[i] = acc
    return y

def lowpass_fft(x, cutoff):            # fast smooth low-pass for long noise
    X = np.fft.rfft(x); f = np.fft.rfftfreq(len(x), 1 / SR)
    X *= 1 / (1 + (f / cutoff) ** 4)
    return np.fft.irfft(X, len(x))

def note(f):
    return 440 * 2 ** ((f - 69) / 12)

# ── wind: band-limited noise, swelling at the start and the end, a whisper under the tour ──
noise = rng.standard_normal(len(t))
w1 = lowpass_fft(noise, 900) - lowpass_fft(noise, 180)
w2 = lowpass_fft(rng.standard_normal(len(t)), 1400) - lowpass_fft(rng.standard_normal(len(t)), 300)
gust = 0.5 + 0.5 * np.sin(2 * np.pi * 0.11 * t) * np.sin(2 * np.pi * 0.047 * t + 1)
wind_level = np.interp(t, [0, 1.2, 3.5, 6, MORE_AT - 2, MORE_AT, OUTRO_AT, LEN - 2.5, LEN], [0, .9, .8, .22, .22, .45, .7, .9, 0])
L += 0.16 * w1 * gust * wind_level; Rr += 0.16 * w2 * (1 - 0.4 * gust) * wind_level

# ── the pad: Fmaj9 - Am7 - Dm9 - Bbmaj7 (a bar each), soft detuned sines, slow swells ──
chords = [[53, 57, 60, 64, 67], [57, 60, 64, 67, 72], [50, 57, 60, 64, 65], [46, 53, 57, 62, 65]]
pad_start = 1.4
pad_level = np.interp(t, [0, pad_start, 6, MORE_AT, MORE_AT + 1.5, OUTRO_AT + 1, LEN - 1.5, LEN], [0, 0, .9, .9, 1.15, 1.0, .5, 0])
for k in range(int((LEN - pad_start) / BAR) + 2):
    start = pad_start + k * BAR
    ch = chords[k % 4]
    seg = (t >= start - 0.05) & (t < start + BAR + 1.6)
    x = t[seg] - start
    shape = np.clip(x / 0.9, 0, 1) * np.clip((BAR + 1.6 - x) / 1.6, 0, 1)
    for j, m in enumerate(ch):
        fr = note(m)
        for det, pan in ((-0.9, 0.3), (0.9, 0.7)):
            wv = np.sin(2 * np.pi * (fr + det) * x + j) + 0.18 * np.sin(2 * np.pi * 2 * (fr + det) * x)
            L[seg] += 0.018 * wv * shape * (1 - pan) * pad_level[seg]
            Rr[seg] += 0.018 * wv * shape * pan * pad_level[seg]

# ── a plucked figure from the tour on: the chord's tones up and down, eighth notes, gently panned ──
arp_from = 7.4
arp_level = np.interp(t, [0, arp_from, arp_from + 3, MORE_AT - 1, MORE_AT + .5, OUTRO_AT, OUTRO_AT + 2, LEN], [0, 0, .8, .8, 1, .8, .3, 0])
order = [0, 2, 3, 4, 3, 2, 1, 2]
step = BEAT / 2
n = int((LEN - arp_from) / step)
for i in range(n):
    start = arp_from + i * step
    bar = int((start - pad_start) // BAR)
    m = chords[bar % 4][order[i % 8]] + 12
    dur = 1.6
    seg = (t >= start) & (t < start + dur)
    x = t[seg] - start
    fr = note(m)
    pl = (np.sin(2 * np.pi * fr * x) + 0.35 * np.sin(2 * np.pi * 2 * fr * x) * np.exp(-x / 0.12)) * env(x, 0.004, 0.42) * np.clip((dur - x) / 0.05, 0, 1)
    pan = 0.5 + 0.35 * np.sin(i * 0.7)
    g = 0.05 * arp_level[seg] * (0.85 + 0.15 * (i % 2 == 0))
    L[seg] += pl * g * (1 - pan); Rr[seg] += pl * g * pan

# ── a soft pulse: a round low thump on 1 and 3, a brushed shaker on the off-beats ──
pulse_from = 12.4
pulse_level = np.interp(t, [0, pulse_from, pulse_from + 4, MORE_AT - .5, MORE_AT + .3, OUTRO_AT, OUTRO_AT + 1.2, LEN], [0, 0, .75, .75, 1, .6, 0, 0])
shaker = lowpass_fft(rng.standard_normal(len(t)), 9000) - lowpass_fft(rng.standard_normal(len(t)), 4000)
k = 0
while pulse_from + k * BEAT < LEN:
    start = pulse_from + k * BEAT
    if k % 2 == 0:                     # thump: a falling sine
        seg = (t >= start) & (t < start + 0.5); x = t[seg] - start
        th = np.sin(2 * np.pi * (52 + 60 * np.exp(-x / 0.03)) * x) * env(x, 0.003, 0.16) * np.clip((0.5 - x) / 0.06, 0, 1)
        L[seg] += 0.22 * th * pulse_level[seg]; Rr[seg] += 0.22 * th * pulse_level[seg]
    s0 = start + BEAT / 2               # shaker on the off-beat
    seg = (t >= s0) & (t < s0 + 0.18); x = t[seg] - s0
    sh = shaker[seg] * env(x, 0.006, 0.045) * np.clip((0.18 - x) / 0.03, 0, 1)
    L[seg] += 0.05 * sh * pulse_level[seg] * 0.8; Rr[seg] += 0.05 * sh * pulse_level[seg]
    k += 1

# ── a little room: two short echoes, then soft limiting and the fades ──
def echo(x, d, g):
    y = x.copy(); n = int(d * SR); y[n:] += g * x[:-n]; return y
L2 = echo(echo(L, 0.231, 0.28), 0.377, 0.18); R2 = echo(echo(Rr, 0.263, 0.28), 0.411, 0.18)
L2 = onepole(L2, 0.55); R2 = onepole(R2, 0.55)
mix = np.stack([L2, R2], 1)
mix = np.tanh(mix * 1.6) / np.tanh(1.6)
mix *= np.interp(t, [0, 0.6, LEN - 1.2, LEN], [0, 1, 1, 0])[:, None]
mix *= 0.89 / np.max(np.abs(mix))
out = SCENE_OUT / "score.wav"
with wave.open(str(out), "wb") as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR)
    w.writeframes((mix * 32767).astype("<i2").tobytes())
print("wrote", out, round(len(t) / SR, 1), "s")
