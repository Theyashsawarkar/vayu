"""Is anyone at the laptop? Reads the real keyboards, mice and touchpads (never what is typed: only that something
happened; wtype's keys go through Wayland, not these devices, so the tour's own keys don't count).
  idle.py wait <seconds> [max]   return once nothing was touched for <seconds> (exit 1 if that doesn't come within max)
  idle.py watch <pid>            stay quiet till a real key, click or touch, then SIGTERM <pid> (the recording stops)"""
import glob, os, select, signal, sys, time
SKIP = ("Accelerometer", "ydotoold", "HDA Intel", "Lid Switch", "Video Bus", "PC Speaker", "Sleep Button", "Power Button")


def devices():
    fds = []
    for p in glob.glob("/dev/input/event*"):
        try:
            name = open(f"/sys/class/input/{os.path.basename(p)}/device/name").read().strip()
            if not any(s in name for s in SKIP):
                fds.append(os.open(p, os.O_RDONLY | os.O_NONBLOCK))
        except OSError:
            pass
    return fds


def drain(fds, timeout):
    r, _, _ = select.select(fds, [], [], timeout)
    for f in r:
        try:
            while os.read(f, 4096):
                pass
        except BlockingIOError:
            pass
    return bool(r)


mode, arg = sys.argv[1], float(sys.argv[2])
fds = devices()
if mode == "wait":
    limit = time.time() + (float(sys.argv[3]) if len(sys.argv) > 3 else 1e9)
    quiet_since = time.time()
    while time.time() - quiet_since < arg:
        if time.time() > limit:
            sys.exit(1)
        if drain(fds, 1.0):
            quiet_since = time.time()
    sys.exit(0)
if mode == "watch":
    while True:
        if drain(fds, 5.0):
            print("someone touched the laptop: stopping the recording", file=sys.stderr)
            os.kill(int(arg), signal.SIGTERM)
            sys.exit(0)
