# off camera: made-up containers (fakes/patra/engine.py, never the real Docker) and Vyom restarted to read them; patra
# opened once so it opens instantly on camera
python3 "$R/fakes/patra/engine.py" "$XDG_RUNTIME_DIR/docker-demo.sock" >/dev/null 2>&1 & demo_engine=$!
sleep 0.5; kill $vd 2>/dev/null; sleep 1
DOCKER_HOST=unix://$XDG_RUNTIME_DIR/docker-demo.sock vyom daemon >>"$O/vyom.log" 2>&1 & vd=$!
sleep 4
panel patra; sleep 4; close; sleep 2
