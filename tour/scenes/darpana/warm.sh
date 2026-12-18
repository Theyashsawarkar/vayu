# off camera: a made-up phone (darpana's own scripts/demo-service.py stands in for ekatva's service) and Vyom restarted
# to reach it; darpana opened once so it opens instantly on camera
python3 /home/yash/personal/darpana/scripts/demo-service.py "$XDG_RUNTIME_DIR/ekatva-demo.sock" >"$O/demo-service.log" 2>&1 & demo_svc=$!
sleep 1; kill $vd 2>/dev/null; sleep 1
EKATVA_SOCKET=$XDG_RUNTIME_DIR/ekatva-demo.sock vyom daemon >>"$O/vyom.log" 2>&1 & vd=$!
sleep 4
panel darpana; sleep 4; close; sleep 2
