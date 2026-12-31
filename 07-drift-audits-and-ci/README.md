# Chapter 7: Drift Audits, Tags & CI Gates

Shows how to run fast, targeted checks with `--tags`, enforce syntax/lint gates with `ansible-lint`, and fail CI if a second playbook run is not `changed=0`.

## Key Commands
```bash
# Read-only audit slice
ansible-playbook -i /workspace/01-inventory/hosts.ini \
  /workspace/07-drift-audits-and-ci/playbook.yml --tags audit --check

# Full syntax + lint + idempotency check
bash /workspace/07-drift-audits-and-ci/verify.sh
```
