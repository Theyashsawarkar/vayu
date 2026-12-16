#!/usr/bin/env python3
"""make-state.py <scenario>: writes the fake state (made-up demo data only)."""
import json, os, sys, time
sc = sys.argv[1] if len(sys.argv) > 1 else "connected"
now = int(time.time())
def net(ssid, sec, sig, freq, chan, bssid, rate, psk=""):
    return {"SSID": ssid, "SECURITY": sec, "SIGNAL": str(sig), "FREQ": f"{freq} MHz", "CHAN": str(chan),
            "BSSID": bssid, "RATE": rate, "psk": psk}
s = {"radio": "enabled", "active": "Home Fiber 5G", "wired": "",
     "nets": [net("Home Fiber 5G", "WPA2", 88, 5180, 36, "AA:BB:CC:00:00:01", "866 Mbit/s", "demo-pass-1"),
              net("Pixel 8 hotspot", "WPA3", 71, 5745, 149, "AA:BB:CC:00:00:02", "540 Mbit/s", "demo-pass-2"),
              net("Home Fiber", "WPA2", 64, 2437, 6, "AA:BB:CC:00:00:03", "130 Mbit/s", "demo-pass-1"),
              net("Cafe Bloom Guest", "", 58, 2412, 1, "AA:BB:CC:00:00:04", "54 Mbit/s"),
              net("Sharma Home 5G", "WPA2 WPA3", 50, 5500, 100, "AA:BB:CC:00:00:08", "400 Mbit/s", "demo-pass-9"),
              net("Office-Staff", "WPA2 802.1X", 42, 5220, 44, "AA:BB:CC:00:00:05", "270 Mbit/s", "x"),
              net("Old Router", "WEP", 31, 2462, 11, "AA:BB:CC:00:00:06", "54 Mbit/s", "x"),
              net("Airport Free WiFi", "", 22, 2462, 11, "AA:BB:CC:00:00:07", "54 Mbit/s")],
     "saved": {"Home Fiber 5G": {"ssid": "Home Fiber 5G", "uuid": "u1", "ts": now - 60, "psk": "demo-pass-1"},
               "Pixel 8 hotspot": {"ssid": "Pixel 8 hotspot", "uuid": "u2", "ts": now - 86400 - 3600, "psk": "demo-pass-2", "metered": "yes"},
               "Home Fiber": {"ssid": "Home Fiber", "uuid": "u3", "ts": now - 5 * 86400, "psk": "demo-pass-1"}},
     "hotspot": {"on": False, "ssid": "demo-laptop", "password": "tulsi-river-42", "band": "a",
                 "internet": "Wired connection 1 (enp3s0)",
                 "clients": [{"mac": "02:00:00:00:00:12", "ip": "10.42.0.12", "name": "Pixel-8"},
                             {"mac": "02:00:00:00:00:37", "ip": "10.42.0.37", "name": "Galaxy-Tab-S9"}]}}
if sc == "off":
    s["radio"] = "disabled"; s["active"] = ""
elif sc == "disconnected":
    s["active"] = ""
elif sc == "ethernet":
    s["active"] = ""; s["wired"] = "Wired connection 1"
elif sc == "hotspot":
    s["active"] = ""; s["wired"] = "Wired connection 1"; s["hotspot"]["on"] = True
elif sc == "wrongsaved":
    s["saved"]["Pixel 8 hotspot"]["psk"] = "old-pass"
elif sc == "nonm":
    s["running"] = False
json.dump(s, open(os.environ.get("TARANG_FAKE_STATE", os.path.expanduser("~/.cache/vyom-redesign/tarang-fake/state.json")), "w"), indent=1)
