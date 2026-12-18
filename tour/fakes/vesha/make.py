"""A made-up vesha world for the tour: a throwaway HOME with three Claude Code accounts (made-up names, emails and
tokens that work nowhere), usage numbers cached so vesha never asks the network. Usage: make.py <home>"""
import json, os, sys, time
H = sys.argv[1]
now = time.time()
acc = [("personal", "yash@vayu.example", "", "max_5x", 34, 61),
       ("studio", "yash@glasshouse.example", "Glasshouse Studio", "max_20x", 88, 72),
       ("research", "yash.s@labs.example", "Northwind Labs", "pro", 12, 23)]
def w(p, d):
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: json.dump(d, f)
st = {"accounts": {}, "default": "personal", "folders": {os.path.join(H, "work/glasshouse"): "studio"}, "switched_at": now - 3600}
cache = {}
for k, (n, email, org, tier, five, week) in enumerate(acc):
    d = os.path.join(H, ".claude") if k == 0 else os.path.join(H, ".local/state/vesha/profiles", n)
    os.makedirs(d, exist_ok=True)
    w(os.path.join(d, ".credentials.json"), {"claudeAiOauth": {"accessToken": f"demo-{n}", "refreshToken": f"demo-refresh-{n}",
        "expiresAt": int((now + 86400 * 30) * 1000), "refreshTokenExpiresAt": int((now + 86400 * (40 - 9 * k)) * 1000),
        "subscriptionType": "max" if "max" in tier else "pro", "rateLimitTier": f"default_claude_{tier}"}})
    pj = {"oauthAccount": {"emailAddress": email, "displayName": "Yash", "organizationName": org, "accountUuid": f"0000000{k}-demo"}}
    w(os.path.join(H, ".claude.json") if k == 0 else os.path.join(d, ".claude.json"), pj)
    st["accounts"][n] = {"main": k == 0, "email": email, "org": org, "plan": ["Max (5x)", "Max (20x)", "Pro"][k], "added": int(now - 86400 * (60 - 20 * k)), "paused": k == 2}
    cache[n] = {"usage": {"five_hour": {"pct": five, "resets_at": time.strftime("%Y-%m-%dT%H:%M:%S+00:00", time.gmtime(now + 3600 * (1 + k)))},
                          "seven_day": {"pct": week, "resets_at": time.strftime("%Y-%m-%dT%H:%M:%S+00:00", time.gmtime(now + 86400 * (2 + k)))}},
                "at": now}
os.makedirs(os.path.join(H, "work/glasshouse"), exist_ok=True)
w(os.path.join(H, ".local/state/vesha/accounts.json"), st)
w(os.path.join(H, ".cache/vesha/usage.json"), cache)
os.makedirs(os.path.join(H, ".config/vesha"), exist_ok=True)
open(os.path.join(H, ".config/vesha/config.toml"), "w").write("[vesha]\nusage_ttl = 999999\n")
