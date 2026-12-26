#!/usr/bin/env bash
# Live 4-pillar Brand-Readiness check (domains + MX/SPF/DMARC DNS + handles + USPTO/US/UK)
# Usage: ./scripts/check-brand-readiness.sh sunwick.com
set -euo pipefail
NAME="${1:-}"
if [ -z "$NAME" ]; then
  echo "Usage: $0 <domain-or-brand-name>" >&2
  exit 1
fi
ENCODED=$(python3 -c 'import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))' "$NAME")
JSON=$(curl -sf "https://findadomain.name/api/brand-readiness/preview?name=${ENCODED}")
python3 - "$JSON" "$NAME" << 'PY'
import json, sys, urllib.parse
d = json.loads(sys.argv[1])
raw = sys.argv[2]
print(f"Brand-Readiness: {d['brandName']} ({d['primaryDomain']}) -> {d['score']}/100 ({d['grade']})")
doms = ", ".join(f".{x['tld']}={x['state']}" for x in d.get("domains", []))
print(f"  Domains:   {doms}")
ed = d.get("emailDeliverability") or {}
print(f"  Email DNS: {ed.get('label', 'n/a')} (SPF: {ed.get('spf')}, DMARC: {ed.get('dmarc')}, CAA: {ed.get('hasCaa')})")
hnd = ", ".join(f"{x['name']}={x['state']}" for x in d.get("handles", []))
print(f"  Handles:   {hnd}")
u = d.get("uspto") or {}
print(f"  USPTO:     {u.get('exactCount', 0)} exact, {u.get('closeCount', 0)} close live marks")
print(f"  Shareable report: https://findadomain.name/brand-readiness?name={urllib.parse.quote(raw)}&utm_source=github")
PY
