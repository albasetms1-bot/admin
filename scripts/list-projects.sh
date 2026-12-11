#!/usr/bin/env bash
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
python3 - "$ROOT/registry/projects.json" <<'PY'
import json,sys
ps=json.load(open(sys.argv[1],encoding='utf-8'))['projects']
if not ps: print("لا توجد مشاريع بعد."); sys.exit()
for p in ps: print(f"{p['name']:<20} {p['status']:<9} {p['created']}  {p['description']}")
PY
