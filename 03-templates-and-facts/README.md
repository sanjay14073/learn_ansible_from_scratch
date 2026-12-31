# Chapter 3: Variables, Facts & Templates

Uses `gather_facts: true`, Jinja2 rendering (`ansible.builtin.template`), runtime overrides (`-e`), and `--check --diff` drift reconciliation against `db-1`.

## Exercises
1. Run `playbook.yml` with `--check --diff`, then apply.
2. Test `-e "max_retries=5" --check --diff` to see extra-var precedence.
3. Append `drift=manual` to `/etc/sre-lab/node-guardrails.conf` on `db-1`, inspect the diff, and reconcile back to `changed=0`.