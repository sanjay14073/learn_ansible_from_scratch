#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INV="${INVENTORY_PATH:-/workspace/01-inventory/hosts.ini}"
PLAY="${SCRIPT_DIR}/playbook.yml"

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore:DSA is deprecated}"

ansible-playbook -i "$INV" "$PLAY" --syntax-check
ansible-playbook -i "$INV" "$PLAY" --check --diff >/dev/null

# First apply + idempotency check
ansible-playbook -i "$INV" "$PLAY" >/dev/null
SECOND_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$SECOND_RUN"

# Simulate out-of-band drift and verify Ansible detects and heals it
docker exec db-1 sh -c "echo 'drift=manual' >> /etc/sre-lab/node-guardrails.conf"
DRIFT_CHECK="$(ansible-playbook -i "$INV" "$PLAY" --check --diff)"
grep -q -- '-drift=manual' <<<"$DRIFT_CHECK" || grep -q -- '+drift=manual' <<<"$DRIFT_CHECK" || grep -q 'changed=' <<<"$DRIFT_CHECK"

HEAL_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=1' <<<"$HEAL_RUN"

THIRD_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$THIRD_RUN"

echo "CH3 template & drift-reconciliation checks passed"