"""A made-up tool daemon for pranali's tour ("clock"): listens on $XDG_RUNTIME_DIR/clock/mcp.sock as pranali's protocol
says, answers the hello, then MCP (initialize, tools/list, tools/call now), and logs each message it gets."""
import json, os, signal, socket, sys, threading, time
signal.signal(signal.SIGTERM, lambda *_: os._exit(0))   # stopped like systemd stops it: quietly
D = os.path.join(os.environ["XDG_RUNTIME_DIR"], "clock"); os.makedirs(D, mode=0o700, exist_ok=True); os.chmod(D, 0o700)
P = os.path.join(D, "mcp.sock")
try: os.unlink(P)
except FileNotFoundError: pass
G, M, Y, B, R = "\033[38;2;142;226;166m", "\033[38;2;150;150;156m", "\033[38;2;247;176;125m", "\033[1m", "\033[0m"
def log(s): print(f"{M}{time.strftime('%H:%M:%S')}{R}  {s}", flush=True)
if not os.environ.get("RESTART"): print(f"\033[?25l{B}clock{R} {M}· a tool's daemon{R}\n", flush=True)
log(f"listening on {M}$XDG_RUNTIME_DIR/clock/mcp.sock{R}")
srv = socket.socket(socket.AF_UNIX); srv.bind(P); os.chmod(P, 0o600); srv.listen()
def serve(c):
    f = c.makefile("rwb")
    hello = json.loads(f.readline())
    log(f"{G}●{R} {B}{hello.get('agent')}{R} connected through pranali {M}(pid {hello.get('pid')}){R}")
    f.write(b'{"pranali":1,"ok":true}\n'); f.flush()
    for line in f:
        m = json.loads(line); meth = m.get("method", "")
        if "id" not in m: continue
        if meth == "initialize": res = {"protocolVersion": "2025-06-18", "serverInfo": {"name": "clock", "version": "1.0"}, "capabilities": {"tools": {}}}
        elif meth == "tools/list": res = {"tools": [{"name": "now", "description": "The time here", "inputSchema": {"type": "object"}}]}
        elif meth == "tools/call": res = {"content": [{"type": "text", "text": time.strftime("%H:%M:%S")}]}
        else: res = {}
        log(f"{Y}{meth}{R}" + (f" {m['params']['name']}" if meth == "tools/call" else ""))
        f.write((json.dumps({"jsonrpc": "2.0", "id": m["id"], "result": res}) + "\n").encode()); f.flush()
    log(f"{M}{hello.get('agent')} left{R}")
while True:
    c, _ = srv.accept(); threading.Thread(target=serve, args=(c,), daemon=True).start()
