#!/usr/bin/env bash
# أرشفة مشروع في السجل (الملفات تبقى كما هي)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="${1:?الاستخدام: $0 <name>}"
python3 - "$ROOT/registry/projects.json" "$NAME" <<'PY'
import json,sys; p,n=sys.argv[1:]
r=json.load(open(p,encoding='utf-8'))
for x in r['projects']:
    if x['name']==n: x['status']='archived'; break
else: sys.exit(f"المشروع '{n}' غير موجود")
json.dump(r,open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=2)
print(f"تمت أرشفة '{n}'.")
PY
