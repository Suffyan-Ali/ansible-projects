#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export ANSIBLE_NOCOLOR=1
ansible-playbook -i alias.ini report-safe.yml
recap=$(ansible-playbook -i alias.ini report-safe.yml)
printf '%s\n' "$recap"
grep -Eq '^ubuntu-alias[[:space:]]*:.*changed=0[[:space:]]' <<< "$recap"
python3 - <<'CHECK'
import csv
from pathlib import Path
from stat import S_IMODE

path = Path('reports/ubuntu-alias.csv')
if S_IMODE(path.parent.stat().st_mode) != 0o700 or S_IMODE(path.stat().st_mode) != 0o600:
    raise SystemExit('Report or directory has unexpected permissions')
with path.open(encoding='utf-8') as f:
    row, = csv.DictReader(f)
if row['alias'] != 'ubuntu-alias' or not row['hostname']:
    raise SystemExit('Alias or hostname missing')
if int(row['cpus']) < 1 or int(row['memory_mb']) < 1:
    raise SystemExit('Invalid resource counts')
print('Report format, permissions and second run verified')
CHECK
