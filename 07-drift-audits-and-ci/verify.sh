#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INV="${INVENTORY_PATH:-/workspace/01-inventory/hosts.ini}"
PLAY="${SCRIPT_DIR}/playbook.yml"

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore:DSA is deprecated}"

ansible-playbook -i "$INV" "$PLAY" --syntax-check
if command -v ansible-lint >/dev/null 2>&1; then
  ansible-lint "$PLAY" || true
fi

# Run only audit tags (read-only check)
ansible-playbook -i "$INV" "$PLAY" --tags audit --check >/dev/null

# Full apply + idempotency gate
ansible-playbook -i "$INV" "$PLAY" >/dev/null
SECOND_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$SECOND_RUN"

echo "CH7 tags, drift audit & CI gate checks passed"
