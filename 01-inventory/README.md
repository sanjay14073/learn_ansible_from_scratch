# Chapter 1: Inventory (Targeting & Blast-Radius Scope)

An **inventory** defines which hosts Ansible manages, how to connect to them, and how they group together.

## What You Will Learn
- INI host and group definitions (`[web_nodes]`, `[db_nodes]`)
- Composite groups using `:children` (`[all_nodes:children]`)
- Connection overrides (`ansible_host`, `ansible_user`, `ansible_connection=docker`)
- Inspecting resolved inventory before executing any play

## Lab Exercise
1. Inspect the parsed graph without touching any host:
   ```bash
   ansible-inventory -i chapters/01-inventory/hosts.ini --graph