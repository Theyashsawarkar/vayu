"""A stand-in for Docker's Engine API on a Unix socket, with made-up containers, for patra's tour (DOCKER_HOST=unix://<sock>).
Two compose stacks and a loose container: one unhealthy (its health check failing), one exited with an error, the rest
up. Restart, stop and start work on the made-up state. Nothing here touches the real Docker.
    python3 engine.py <socket>"""
import json, os, socketserver, sys, time
from http.server import BaseHTTPRequestHandler

NOW = time.time()
def c(cid, name, image, project, service, state, status, ports=(), health=None, exit_code=0, cmd="", started=3600):
    return {"Id": cid * 4, "Names": ["/" + name], "Image": image, "State": state, "Status": status, "Command": cmd,
            "Created": int(NOW - 86400 * 3), "Ports": [{"IP": "0.0.0.0", "PrivatePort": p, "PublicPort": q, "Type": "tcp"} for p, q in ports],
            "Labels": ({"com.docker.compose.project": project, "com.docker.compose.service": service} if project else {}),
            "_health": health, "_exit": exit_code, "_started": started}
C = [
    c("a1b2c3d4e5f6"[:12], "shop-web-1", "nginx:1.27-alpine", "shop", "web", "running", "Up 3 hours (healthy)", [(80, 8080)], "healthy", cmd="nginx -g 'daemon off;'"),
    c("b2c3d4e5f6a1", "shop-api-1", "node:22-alpine", "shop", "api", "running", "Up 3 hours (unhealthy)", [(3000, 3000)], "unhealthy", cmd="node server.js"),
    c("c3d4e5f6a1b2", "shop-db-1", "postgres:17", "shop", "db", "running", "Up 3 hours", [(5432, 5432)], cmd="postgres"),
    c("d4e5f6a1b2c3", "shop-worker-1", "python:3.13-slim", "shop", "worker", "exited", "Exited (1) 12 minutes ago", exit_code=1, cmd="python worker.py"),
    c("e5f6a1b2c3d4", "blog-ghost-1", "ghost:5", "blog", "ghost", "running", "Up 5 hours", [(2368, 2368)], cmd="node current/index.js"),
    c("f6a1b2c3d4e5", "blog-mysql-1", "mysql:8.4", "blog", "mysql", "running", "Up 5 hours", cmd="mysqld"),
    c("a6b5c4d3e2f1", "redis", "redis:7-alpine", None, None, "running", "Up 2 days", [(6379, 6379)], cmd="redis-server"),
    c("b6a5c4d3e2f1", "minio", "minio/minio", None, None, "exited", "Exited (0) 2 days ago", cmd="server /data"),
]
CPU = {"shop-web-1": 0.4, "shop-api-1": 23.0, "shop-db-1": 3.1, "blog-ghost-1": 1.2, "blog-mysql-1": 2.4, "redis": 0.6}
MEM = {"shop-web-1": 18, "shop-api-1": 412, "shop-db-1": 186, "blog-ghost-1": 240, "blog-mysql-1": 380, "redis": 9}
LOGS = {"shop-api-1": ["GET /health 503 Service Unavailable", "db pool exhausted (20/20), waiting", "GET /api/cart 200 14ms",
                       "GET /health 503 Service Unavailable", "retrying db connection in 2s"],
        "shop-worker-1": ["starting worker (queue: emails)", "connecting to redis://redis:6379", "ConnectionError: queue 'emails' not found", "exit 1"]}
ticks = {}

def find(cid):
    return next((x for x in C if x["Id"].startswith(cid) or x["Names"][0][1:] == cid), None)

def inspect(x):
    h = x["_health"]
    st = {"Status": x["State"], "Running": x["State"] == "running", "ExitCode": x["_exit"], "OOMKilled": False, "Error": "",
          "StartedAt": time.strftime("%Y-%m-%dT%H:%M:%S.000000000Z", time.gmtime(NOW - x["_started"])),
          "FinishedAt": time.strftime("%Y-%m-%dT%H:%M:%S.000000000Z", time.gmtime(NOW - 720)) if x["State"] == "exited" else "0001-01-01T00:00:00Z"}
    cfg = {"Image": x["Image"]}
    if h:
        out = "HTTP 503: db pool exhausted" if h == "unhealthy" else "HTTP 200 OK"
        st["Health"] = {"Status": h, "FailingStreak": 4 if h == "unhealthy" else 0, "Log": [{"Output": out}] * 3}
        cfg["Healthcheck"] = {"Test": ["CMD-SHELL", "wget -qO- localhost:%d/health" % (x["Ports"][0]["PrivatePort"] if x["Ports"] else 80)]}
    return {"Id": x["Id"], "Name": x["Names"][0], "State": st, "Config": cfg, "RestartCount": 0, "HostConfig": {"Memory": 0}}

class H(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    def log_message(self, *a): pass
    def send(self, code, body=b"", ctype="application/json"):
        if not isinstance(body, bytes): body = json.dumps(body).encode()
        self.send_response(code); self.send_header("Content-Type", ctype); self.send_header("Content-Length", str(len(body)))
        self.end_headers(); self.wfile.write(body)
    def do_GET(self):
        p = self.path.split("?")[0]
        if p.endswith("/containers/json"):
            return self.send(200, [{k: v for k, v in x.items() if not k.startswith("_")} for x in C])
        parts = p.strip("/").split("/")
        if p.endswith("/events"):
            return self.send(200, b"", "application/json")
        if len(parts) >= 3 and parts[-3] == "containers":
            x = find(parts[-2])
            if not x: return self.send(404, {"message": "no such container"})
            what = parts[-1]
            if what == "json": return self.send(200, inspect(x))
            if what == "stats":
                n = x["Names"][0][1:]; t = ticks[n] = ticks.get(n, 0) + 1
                if x["State"] != "running": return self.send(200, {})
                sysu = 10**12 + t * 4 * 10**9; cpu = int(CPU.get(n, 0.5) / 100 / 4 * 4 * 10**9 * t * (1 + 0.15 * ((t % 3) - 1)))
                return self.send(200, {"cpu_stats": {"cpu_usage": {"total_usage": cpu}, "system_cpu_usage": sysu, "online_cpus": 4},
                                       "memory_stats": {"usage": MEM.get(n, 20) * 2**20, "limit": 16 * 2**30, "stats": {"inactive_file": 0}}})
            if what == "logs":
                n = x["Names"][0][1:]
                lines = LOGS.get(n, ["ready to accept connections"])
                body = "".join(time.strftime("%Y-%m-%dT%H:%M:%S.000000000Z ", time.gmtime(NOW - 60 * (len(lines) - i))) + l + "\n" for i, l in enumerate(lines))
                return self.send(200, body.encode(), "text/plain")
        if p.endswith("/_ping"): return self.send(200, b"OK", "text/plain")
        if p.endswith("/version"): return self.send(200, {"Version": "27.4.0", "ApiVersion": "1.47"})
        self.send(404, {"message": "not here"})
    def do_POST(self):
        parts = self.path.split("?")[0].strip("/").split("/")
        x = find(parts[-2]) if len(parts) >= 3 else None
        n = int(self.headers.get("Content-Length") or 0)
        if n: self.rfile.read(n)
        if not x: return self.send(404, {"message": "no such container"})
        verb = parts[-1]
        if verb in ("restart", "start"):
            time.sleep(1.2)
            x["State"] = "running"; x["_started"] = 2; x["_exit"] = 0
            if x["_health"]: x["_health"] = "healthy"
            x["Status"] = "Up 2 seconds" + (" (healthy)" if x["_health"] else "")
            LOGS.pop(x["Names"][0][1:], None)
        elif verb == "stop":
            x["State"] = "exited"; x["Status"] = "Exited (0) 1 second ago"; x["_exit"] = 0
        self.send(204, b"")

class S(socketserver.ThreadingMixIn, socketserver.UnixStreamServer):
    daemon_threads = True

path = sys.argv[1]
if os.path.exists(path): os.unlink(path)
S(path, H).serve_forever()
