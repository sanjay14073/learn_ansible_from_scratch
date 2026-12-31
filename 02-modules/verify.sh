#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INV="${INVENTORY_PATH:-/workspace/01-inventory/hosts.ini}"
PLAY="${SCRIPT_DIR}/playbook.yml"

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore:DSA is deprecated}"

ansible-playbook -i "$INV" "$PLAY" --syntax-check
ansible-playbook -i "$INV" "$PLAY" --check --diff >/dev/null

# Apply twice and assert the second run reports changed=0 for db-1
ansible-playbook -i "$INV" "$PLAY" >/dev/null
SECOND_RUN="$(ansible-playbook -i "$INV" "$PLAY")"

echo "$SECOND_RUN" | grep -qE 'db-1.*changed=0'
echo "CH2 modules idempotency check passed"