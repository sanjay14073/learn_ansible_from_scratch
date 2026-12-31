#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INV="${INVENTORY_PATH:-/workspace/01-inventory/hosts.ini}"
PLAY="${SCRIPT_DIR}/playbook.yml"

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore:DSA is deprecated}"

ansible-playbook -i "$INV" "$PLAY" --syntax-check
ansible-playbook -i "$INV" "$PLAY" --check --diff >/dev/null

# Ensure clean baseline first
ansible-playbook -i "$INV" "$PLAY" >/dev/null
CLEAN_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$CLEAN_RUN"

# Inject drift and verify handler runs once
docker exec db-1 sh -c "echo 'drift=manual' >> /etc/sre-lab/node-guardrails.conf"
DRIFT_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -q 'RUNNING HANDLER \[Record config reload marker\]' <<<"$DRIFT_RUN"

# Confirm subsequent run is completely quiet
AFTER_HEAL="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$AFTER_HEAL"

echo "CH4 handlers & guardrails checks passed"