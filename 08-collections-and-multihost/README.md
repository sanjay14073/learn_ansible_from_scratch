# Chapter 8: Collections & Multi-Host Targets

Consolidates course defaults into `ansible.cfg`, demonstrates group-aware multi-host metadata (`group_names`), and keeps `requirements.yml` collections cleanly separated from playbooks.

## Key Concepts
- **`ansible.cfg`**: Centralizes inventory path, retry behavior, and callback settings so commands stay short and consistent across teams.
- **Collections (`requirements.yml`)**: Extend core modules (e.g., `community.docker`) without vendoring custom Python scripts.
- **Multi-host scaling**: Add `db-2` or SSH-backed `web_nodes` into `hosts.ini` and use `--limit` to roll out changes safely in batches.

## Verify
```bash
bash /workspace/08-collections-and-multihost/verify.sh
```
