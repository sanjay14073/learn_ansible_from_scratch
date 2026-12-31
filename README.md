# Learn Ansible from Scratch

A hands-on, local-first Ansible course focused on **infrastructure automation, idempotency, and drift management** using a custom Debian control-node container (`ansible-core` 2.22.1) and Docker targets.

## Chapters

| Chapter | Directory | Core Concept |
| :--- | :--- | :--- |
| **01** | `01-inventory/` | Static inventory, groups, and parse-time resolution (`ansible-inventory`) |
| **02** | `02-modules/` | Declarative vs. imperative modules and idempotency (`changed=0`) |
| **03** | `03-templates-and-facts/` | `gather_facts`, variables, Jinja2 templates, and `--check --diff` drift detection |
| **04** | `04-handlers-and-guardrails/` | Handlers (`notify`), conditionals (`when`), and `failed_when` guardrails |
| **05** | `05-roles-and-structure/` | Reusable role layout (`defaults/`, `tasks/`, `templates/`, `handlers/`) |
| **06** | `06-secrets-and-vault/` | Encrypting and decrypting secrets with `ansible-vault` |
| **07** | `07-drift-audits-and-ci/` | Tags (`--tags`), `ansible-lint`, and automated idempotency CI gates |
| **08** | `08-collections-and-multihost/` | Collections (`requirements.yml`), `ansible.cfg`, and multi-host targeting |

## Quick Start

```bash
docker build -t ansible-course-control:2.22.1 .
docker run --rm -it \
  -v "$(pwd):/workspace" \
  -v /var/run/docker.sock:/var/run/docker.sock \
  ansible-course-control:2.22.1
```

Inside the container, run any chapter's `verify.sh`, for example:
```bash
bash /workspace/05-roles-and-structure/verify.sh
```
