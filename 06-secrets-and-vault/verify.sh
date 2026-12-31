#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INV="${INVENTORY_PATH:-/workspace/01-inventory/hosts.ini}"
PLAY="${SCRIPT_DIR}/playbook.yml"

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore:DSA is deprecated}"

TMP_PASS="$(mktemp)"
TMP_SECRET="$(mktemp)"
trap 'rm -f "$TMP_PASS" "$TMP_SECRET"' EXIT

echo "lab-vault-pass" > "$TMP_PASS"
cp "${SCRIPT_DIR}/vars/secrets.example.yml" "$TMP_SECRET"
ansible-vault encrypt --vault-password-file "$TMP_PASS" "$TMP_SECRET" >/dev/null

ansible-playbook -i "$INV" "$PLAY" --syntax-check
ansible-playbook -i "$INV" "$PLAY" \
  --vault-password-file "$TMP_PASS" \
  -e "secrets_file=$TMP_SECRET" >/dev/null

SECOND_RUN="$(ansible-playbook -i "$INV" "$PLAY" \
  --vault-password-file "$TMP_PASS" \
  -e "secrets_file=$TMP_SECRET")"
grep -qE 'db-1.*changed=0' <<<"$SECOND_RUN"

echo "CH6 vault & secret-hygiene checks passed"
