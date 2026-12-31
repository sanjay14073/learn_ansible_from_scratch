# Chapter 2: Modules (Idempotent State & Drift Control)

In Chapter 1 (`01-inventory/`), you defined *where* targets live and verified parse-time resolution with `ansible-inventory`. In this chapter, you execute **modules** against a real target (`db-1`) over `ansible_connection=docker` and verify **idempotency**.

## Core Concept: Declarative Modules vs. Imperative Commands

| Approach | Examples | Behavior on Re-run |
| :--- | :--- | :--- |
| **State-aware (preferred)** | `ansible.builtin.file`, `ansible.builtin.copy`, `ansible.builtin.template` | Checks current state first; mutates only if it differs (`changed=0` when already converged). |
| **Imperative escape hatch** | `ansible.builtin.command`, `ansible.builtin.shell` | Runs blindly unless guarded with `changed_when`, `creates`, or `removes`. Without guards, read-only checks report false `changed=1`. |

## Lab Files
- `playbook.yml`: Verifies connectivity (`ping`), creates `/etc/sre-lab`, writes `/etc/sre-lab/owner.txt`, and reads the kernel release (`uname -r`) with `changed_when: false`.
- `verify.sh`: Runs syntax check, dry-run (`--check --diff`), applies twice, and asserts the second run reports `changed=0` for `db-1`.

## Prerequisites
- Control node image built with `docker-ce-cli` baked in:
  ```bash
  docker build -t ansible-course-control:2.22.1 .