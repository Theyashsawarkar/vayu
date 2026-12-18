"""A made-up agent for pranali's tour: its MCP client is `pranali clock`, exactly as an agent's config would run it.
Asks for the tools, then calls `now` every two seconds; pranali keeps the line open across the daemon's restarts."""
import json, subprocess, time
G, M, Y, B, R, C = "\033[38;2;142;226;166m", "\033[38;2;150;150;156m", "\033[38;2;247;176;125m", "\033[1m", "\033[0m", "\033[38;2;147;196;255m"
print(f"\033[?25l{B}claude{R} {M}· an agent; its MCP server is{R} {C}pranali clock{R}\n", flush=True)
p = subprocess.Popen(["pranali", "clock", "--agent", "claude"], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True, bufsize=1)
n = 0
def call(method, params=None):
    global n; n += 1
    p.stdin.write(json.dumps({"jsonrpc": "2.0", "id": n, "method": method, "params": params or {}}) + "\n"); p.stdin.flush()
    return json.loads(p.stdout.readline())["result"]
time.sleep(1.2)
print(f"{Y}→{R} initialize", flush=True); r = call("initialize", {"protocolVersion": "2025-06-18", "capabilities": {}, "clientInfo": {"name": "claude"}})
print(f"{G}←{R} {r['serverInfo']['name']} {r['serverInfo']['version']}", flush=True); p.stdin.write('{"jsonrpc":"2.0","method":"notifications/initialized"}\n'); p.stdin.flush()
time.sleep(1.0)
print(f"{Y}→{R} tools/list", flush=True); r = call("tools/list")
print(f"{G}←{R} " + ", ".join(t["name"] + f" {M}({t['description']}){R}" for t in r["tools"]), flush=True)
while True:
    time.sleep(2.0)
    print(f"{Y}→{R} tools/call now", flush=True); t0 = time.time(); r = call("tools/call", {"name": "now", "arguments": {}})
    print(f"{G}←{R} {B}{r['content'][0]['text']}{R}  {M}{(time.time() - t0) * 1000:.0f} ms{R}", flush=True)
