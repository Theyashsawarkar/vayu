"""Recording only (on PYTHONPATH inside the private session): Vyom's live state keeps its real shape, but every
network, device, address and name is swapped for a made-up one before any panel sees it."""
import copy, importlib.abc, importlib.util, json, os, sys

# The tour's desktop has no real system bus (session.sh), so NetworkManager and BlueZ answer nothing; their snapshots come
# from fakes/snapshots/, made once (TOUR_DUMP=1, read-only, with the bus) from the real shape with every name made up.
SNAPS = os.environ.get("TOUR_SNAPS", "")
DUMP = os.environ.get("TOUR_DUMP") == "1"


def saved(kind, snap, empty):
    path = os.path.join(SNAPS, kind + ".json")
    if DUMP and not empty:
        os.makedirs(SNAPS, exist_ok=True)
        with open(path, "w") as f:
            json.dump(snap, f, indent=1, default=str)
        return snap
    if empty and os.path.exists(path):
        return json.load(open(path))
    return snap

DEMO_SSIDS = ["Home Fiber 5G", "Home Fiber", "Cafe Bloom", "Library Guest", "Studio 4B", "Aurora Mesh",
              "Riverside Lofts", "Metro Free WiFi", "Greenhouse", "Rooftop", "Lantern Co-work", "Orchard Lane"]
DEMO_BT = [
    {"name": "Aurora Buds Pro", "icon": "audio-headset", "class": 0x240418, "connected": True, "battery": 82,
     "uuids": ["0000110b-0000-1000-8000-00805f9b34fb", "0000110e-0000-1000-8000-00805f9b34fb", "0000111e-0000-1000-8000-00805f9b34fb"]},
    {"name": "Desk Keyboard", "icon": "input-keyboard", "class": 0x002540, "connected": True, "battery": 64,
     "uuids": ["00001124-0000-1000-8000-00805f9b34fb", "0000180f-0000-1000-8000-00805f9b34fb"]},
    {"name": "Travel Speaker", "icon": "audio-speaker", "class": 0x240414, "connected": False, "battery": None,
     "uuids": ["0000110b-0000-1000-8000-00805f9b34fb"]},
    {"name": "Phone", "icon": "phone", "class": 0x5a020c, "connected": False, "battery": None,
     "uuids": ["00001105-0000-1000-8000-00805f9b34fb", "0000110a-0000-1000-8000-00805f9b34fb"]},
]


def mac(i):
    return "AA:BB:CC:00:%02X:%02X" % (i // 256, i % 256)


def wifi(snap):
    if not isinstance(snap, dict):
        return saved("wifi", {}, True)
    names, done = {}, set()
    def ssid(v):
        if not v:
            return v
        if v not in names:
            names[v] = DEMO_SSIDS[len(names) % len(DEMO_SSIDS)]
        return names[v]
    act = snap.get("active") or {}
    if act.get("ssid"):
        ssid(act["ssid"])                                    # the one you're on becomes "Home Fiber 5G"
    def rename(obj, i):
        if id(obj) in done:                                  # "active" may be one of the access points itself
            return
        done.add(id(obj)); obj["ssid"] = ssid(obj.get("ssid")); obj["bssid"] = mac(i)
    for i, ap in enumerate(snap.get("aps") or []):
        rename(ap, i + 1)
    if act:
        rename(act, 1)
    for i, s in enumerate(snap.get("saved") or []):
        if s.get("ssid"):
            s["ssid"] = ssid(s["ssid"])
        s["name"] = s.get("ssid") or ("Wired" if s.get("type") == "ethernet" else "Connection %d" % (i + 1))
        s["server"] = ""; s["apn"] = ""
    for c in snap.get("connections") or []:
        c["ssid"] = ssid(c.get("ssid")); c["name"] = c.get("ssid") or c.get("name", "")
        c["mac"] = mac(200); c["bssid"] = mac(1)
        c["ip4"] = ["192.168.1.24/24"]; c["ip6"] = []; c["gateway"] = "192.168.1.1"; c["gateway6"] = ""
        c["dns"] = ["1.1.1.1", "9.9.9.9"]
    if snap.get("connection"):
        snap["connection"]["name"] = act.get("ssid") or "Home Fiber 5G"
    snap.update(ip4=["192.168.1.24/24"], ip6=[], gateway="192.168.1.1", dns=["1.1.1.1", "9.9.9.9"], mac=mac(200))
    return saved("wifi", snap, not (snap.get("aps") or snap.get("active")))


def bluetooth(snap):
    if not isinstance(snap, dict):
        return saved("bluetooth", {}, True)
    ad = snap.get("adapter")
    if ad:
        ad.update(alias="vayu", address=mac(300), powered=True, blocked=False, power_state="on")
        base = ad.get("path") or "/org/bluez/hci0"
        devs = []
        for i, d in enumerate(DEMO_BT):
            m = mac(400 + i)
            devs.append({"path": base + "/dev_" + m.replace(":", "_"), "mac": m, "name": d["name"], "alias": d["name"],
                         "icon": d["icon"], "connected": d["connected"], "paired": True, "bonded": True, "trusted": True,
                         "blocked": False, "rssi": None, "uuids": d["uuids"], "class": d["class"], "battery": d["battery"]})
        snap["devices"] = devs
    return saved("bluetooth", snap, not ad)


PATCH = {"Wifi": wifi, "Bluetooth": bluetooth}
if os.environ.get("TOUR_REAL") == "1":          # recording on the real desktop: only the networks are made up; Bluetooth
    PATCH = {"Wifi": wifi}                       # stays real so earbuds show their own left / right / case


def patch(mod):
    for cls_name, fn in PATCH.items():
        cls = getattr(mod, cls_name, None)
        if cls is None or getattr(cls, "_demo", False):
            continue
        real = cls.snapshot
        def snapshot(self, _real=real, _fn=fn):
            return _fn(_real(self))
        cls.snapshot = snapshot
        cls._demo = True


class Finder(importlib.abc.MetaPathFinder):
    def find_spec(self, name, path, target=None):
        if name not in ("vyom.live", "vyom.config"):
            return None
        sys.meta_path.remove(self)
        try:
            spec = importlib.util.find_spec(name)
        finally:
            sys.meta_path.insert(0, self)
        if name == "vyom.config" and not os.environ.get("TOUR_VYOM_CONFIG"):
            return spec
        if spec is None or spec.loader is None:
            return spec
        real = spec.loader.exec_module
        def exec_module(module, _real=real, _name=name):
            _real(module)
            if _name == "vyom.config":
                # recording on the real desktop: Vyom reads the tour's config (lock, power, Jyoti... as stand-ins)
                if os.environ.get("TOUR_VYOM_CONFIG"):
                    module.PATH = os.environ["TOUR_VYOM_CONFIG"]
            else:
                patch(module)
        spec.loader.exec_module = exec_module
        return spec


sys.meta_path.insert(0, Finder())
