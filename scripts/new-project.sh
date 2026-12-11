#!/usr/bin/env bash
# إنشاء مشروع جديد تحت إشراف admin
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="${1:-}"; DESC="${2:-}"
[[ "$NAME" =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "الاستخدام: $0 <name> [\"description\"]  (أحرف صغيرة وأرقام وشرطات)"; exit 1; }
DIR="$ROOT/projects/$NAME"
[ -e "$DIR" ] && { echo "المشروع '$NAME' موجود مسبقاً"; exit 1; }
DATE="$(date +%Y-%m-%d)"

cp -r "$ROOT/templates/project" "$DIR"
for f in "$DIR"/README.md "$DIR"/CLAUDE.md; do
  python3 - "$f" "$NAME" "$DESC" "$DATE" <<'PY'
import sys; p,n,d,t=sys.argv[1:]
s=open(p,encoding='utf-8').read().replace('{{NAME}}',n).replace('{{DESCRIPTION}}',d).replace('{{DATE}}',t)
open(p,'w',encoding='utf-8').write(s)
PY
done

git -C "$DIR" init -q -b main
git -C "$DIR" add -A
git -C "$DIR" commit -q -m "Initial commit: $NAME (managed by admin)"

python3 - "$ROOT/registry/projects.json" "$NAME" "$DESC" "$DATE" <<'PY'
import json,sys; p,n,d,t=sys.argv[1:]
r=json.load(open(p,encoding='utf-8'))
r['projects'].append({"name":n,"description":d,"path":f"projects/{n}","created":t,"status":"active"})
json.dump(r,open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=2)
PY
echo "تم إنشاء المشروع '$NAME' في projects/$NAME وتسجيله."
