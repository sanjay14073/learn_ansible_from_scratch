#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INV="${INVENTORY_PATH:-/workspace/01-inventory/hosts.ini}"
PLAY="${SCRIPT_DIR}/playbook.yml"

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore:DSA is deprecated}"
export ANSIBLE_CONFIG="${SCRIPT_DIR}/ansible.cfg"

ansible-playbook -i "$INV" "$PLAY" --syntax-check
ansible-playbook -i "$INV" "$PLAY" >/dev/null
SECOND_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$SECOND_RUN"

echo "CH8 collections & multi-host checks passed"
