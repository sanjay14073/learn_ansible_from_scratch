#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/../.." && pwd)"

if [[ -n "${INVENTORY_PATH:-}" ]]; then
  INV="$INVENTORY_PATH"
elif [[ -f "${SCRIPT_DIR}/hosts.ini" ]]; then
  INV="${SCRIPT_DIR}/hosts.ini"
else
  INV="${REPO_ROOT}/chapters/01-inventory/hosts.ini"
fi

if [[ ! -f "$INV" ]]; then
  echo "ERROR: Inventory not found. Checked: ${SCRIPT_DIR}/hosts.ini and ${REPO_ROOT}/chapters/01-inventory/hosts.ini" >&2
  exit 1
fi

export PYTHONWARNINGS="${PYTHONWARNINGS:-ignore::cryptography.utils.CryptographyDeprecationWarning}"

GRAPH_OUT="$(ansible-inventory -i "$INV" --graph)"

grep -Fq -- "all_nodes" <<<"$GRAPH_OUT"
grep -Fq -- "web_nodes" <<<"$GRAPH_OUT"
grep -Fq -- "db_nodes" <<<"$GRAPH_OUT"

ansible db_nodes -i "$INV" --list-hosts | grep -Fq "db-1"

echo "CH1 inventory checks passed ($INV)"