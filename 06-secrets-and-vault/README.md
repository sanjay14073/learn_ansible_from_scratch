# Chapter 6: Secrets & Ansible Vault

Keeps tokens and credentials out of plaintext Git commits using `ansible-vault`, strict file modes (`0600`), and `no_log: true` so secrets never leak into CI/stdout logs.

## Key Commands
```bash
# Encrypt a vars file
ansible-vault encrypt vars/secrets.yml

# View encrypted file without leaving plaintext on disk
ansible-vault view vars/secrets.yml

# Run playbook with a vault password file
ansible-playbook -i /workspace/01-inventory/hosts.ini \
  /workspace/06-secrets-and-vault/playbook.yml \
  --vault-password-file /path/to/vault-pass.txt
```

## Verify
```bash
bash /workspace/06-secrets-and-vault/verify.sh
```
