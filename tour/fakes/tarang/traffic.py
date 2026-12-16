#!/usr/bin/env python3
"""traffic.py <dir>: made-up Wi-Fi counters (rx/tx bytes, signal) that move like
a real minute (a download burst, a video call, quiet), for tarang's live view."""
import math, os, random, sys, time
d = sys.argv[1]
os.makedirs(f"{d}/net/wlan0/statistics", exist_ok=True)
rx, tx, t0 = 2_140_000_000, 318_000_000, time.time()
while True:
    t = time.time() - t0
    burst = 9e6 * max(0, math.sin(t / 7)) ** 3          # a download coming and going
    rx += int((1.2e6 + burst + random.uniform(0, 4e5)) * 0.5)
    tx += int((1.1e5 + 2.5e5 * max(0, math.sin(t / 5 + 1)) + random.uniform(0, 6e4)) * 0.5)
    for name, v in (("rx_bytes", rx), ("tx_bytes", tx)):
        with open(f"{d}/net/wlan0/statistics/{name}.tmp", "w") as f:
            f.write(str(v))
        os.replace(f"{d}/net/wlan0/statistics/{name}.tmp", f"{d}/net/wlan0/statistics/{name}")
    lvl = -47 - 3 * math.sin(t / 9) + random.uniform(-1, 1)
    q = max(0, min(70, 70 + (lvl + 40)))
    with open(f"{d}/wireless.tmp", "w") as f:
        f.write("Inter-| sta-|   Quality        |\n face | tus | link level noise |\n"
                f" wlan0: 0000   {q:.0f}.  {lvl:.0f}.  -256        0      0      0      0      0        0\n")
    os.replace(f"{d}/wireless.tmp", f"{d}/wireless")
    time.sleep(0.5)
