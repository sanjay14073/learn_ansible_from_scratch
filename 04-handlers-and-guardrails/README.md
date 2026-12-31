# Chapter 4: Handlers, Conditionals & Failure Guardrails

In Chapter 3 (`03-templates-and-facts/`), you rendered dynamic configuration from live facts and variables and caught manual drift with `--check --diff`. In this chapter, you control **what runs only when state changes** (`handlers`), **what skips cleanly** (`when`), and **how to guard against silent failures** (`failed_when`).

## Core Concepts

| Mechanism | Purpose | Behavior |
| :--- | :--- | :--- |
| **Handlers (`notify` + `handlers:`)** | React to real changes (e.g., reload a service, write a marker) | Runs **once at the end of the play**, and **only if** a notifying task reported `changed`. Stays silent on `changed=0` runs. |
| **Conditionals (`when:`)** | Scope tasks by facts, vars, or registered results | Marks inapplicable hosts `skipped` instead of `failed`. |
| **Failure Guardrails (`failed_when:`)** | Define explicit pass/fail contracts | Replaces blanket `ignore_errors: true` so expected non-zero probes don't hide real outages. |

## Lab Files
- `playbook.yml`: Renders `/etc/sre-lab/node-guardrails.conf` (reusing the Chapter 3 template), notifies `Record config reload marker` on change, probes the config file with `failed_when`, and runs a conditional verification check gated by `reload_on_drift`.
- `verify.sh`: Checks syntax, dry-run (`--check --diff`), clean baseline (`changed=0`), injects manual drift to confirm `RUNNING HANDLER [Record config reload marker]` fires once, and verifies the subsequent run returns to `changed=0`.

## Lab Exercise

1. **Run against a clean baseline (handler should stay silent):**
   ```bash
   INV=/workspace/01-inventory/hosts.ini
   PLAY=/workspace/04-handlers-and-guardrails/playbook.yml

   ansible-playbook -i "$INV" "$PLAY"