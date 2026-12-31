#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INV="${INVENTORY_PATH:-/workspace/01-inventory/hosts.ini}"
PLAY="${SCRIPT_DIR}/playbook.yml"

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore:DSA is deprecated}"
export ANSIBLE_ROLES_PATH="${SCRIPT_DIR}/roles:${ANSIBLE_ROLES_PATH:-}"

ansible-playbook -i "$INV" "$PLAY" --syntax-check
ansible-playbook -i "$INV" "$PLAY" --check --diff >/dev/null

ansible-playbook -i "$INV" "$PLAY" >/dev/null
SECOND_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$SECOND_RUN"

docker exec db-1 sh -c "echo 'drift=manual' >> /etc/sre-lab/node-guardrails.conf"
DRIFT_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -q 'RUNNING HANDLER \[sre_guardrails : Record config reload marker\]' <<<"$DRIFT_RUN"

THIRD_RUN="$(ansible-playbook -i "$INV" "$PLAY")"
grep -qE 'db-1.*changed=0' <<<"$THIRD_RUN"

echo "CH5 roles & idempotency checks passed"
