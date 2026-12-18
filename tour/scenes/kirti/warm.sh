# off camera: Kīrti's made-up world, as its own scripts/ui_walk.sh builds it (every outside effect faked: no systemd,
# no browser, no claude, no network ledger, no blog), its demo store (scripts/demo.py: made-up stories, people, ideas)
# in the session's private data dir; Vyom restarted with that environment so its panel reads only that
KT=$R/state/kirti; KR=/home/yash/personal/kirti; mkdir -p "$KT/units" "$KT/network" "$KT/images" "$KT/bin"
export KIRTI_SYSTEMCTL=/bin/true KIRTI_NOTIFY=/bin/true KIRTI_UNITS=$KT/units KIRTI_NO_WAIT=1 KIRTI_NO_REAL_LEDGER=1
export KIRTI_SUTRADHAR="python3 $KR/tests/fake_sutradhar.py" FAKE_LOG=$KT/sutra.log
export KIRTI_CLAUDE="python3 $KR/tests/fake_claude.py" KIRTI_CHROMIUM="python3 $KR/tests/fake_chromium.py"
export KIRTI_IMAGES=$KT/images KIRTI_GH=/bin/false KIRTI_BLOG_REPO="" FAKE_CLAUDE_LOG=$KT/claude.log FAKE_DRAFT=$KT/drafts.json
echo '["Made-up answer: nothing was sent."]' > "$FAKE_DRAFT"
export KIRTI_NETWORK_TOML=$KT/network.toml
printf 'data_dir = "%s/network"\ninterests = ["Node.js", "System design"]\ncategories = ["founder", "recruiter", "engineer", "community"]\nlinkedin_per_day = 15\nlinkedin_per_week = 100\nmin_score = 55\n' "$KT" > "$KIRTI_NETWORK_TOML"
printf 'ts,platform,key,profile,name,headline,company,category,score,action,note,status,why\n' > "$KT/network/contacted.csv"
printf '#!/bin/sh\nexec python3 %s/bin/kirti "$@"\n' "$KR" > "$KT/bin/kirti"; chmod +x "$KT/bin/kirti"
printf '#!/bin/sh\nexit 0\n' > "$KT/bin/xdg-open"; chmod +x "$KT/bin/xdg-open"
export PATH=$KT/bin:$PATH
PYTHONDONTWRITEBYTECODE=1 python3 "$KR/scripts/demo.py" > "$O/demo.log" 2>&1
kill $vd; sleep 0.6; vyom daemon >>"$O/vyom.log" 2>&1 & vd=$!; sleep 4
panel kirti; sleep 4; close; sleep 2
