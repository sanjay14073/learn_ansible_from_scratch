# Chapter 5: Roles & Reusable Infra Structure

Packages tasks, templates, defaults, and handlers into a reusable `sre_guardrails` role so playbooks stay thin policy entrypoints.

## Role Layout
- `defaults/main.yml`: Safe, overridable defaults prefixed with `sre_guardrails_`.
- `tasks/main.yml`: Convergent workflow.
- `templates/node-guardrails.conf.j2`: Role-scoped Jinja2 template.
- `handlers/main.yml`: Role-local handler (`sre_guardrails : Record config reload marker`).

## Verify
```bash
bash /workspace/05-roles-and-structure/verify.sh
```
