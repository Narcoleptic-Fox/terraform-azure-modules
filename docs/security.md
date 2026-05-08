# Security Principles

Every module records security enforcements in `main.tf` comments so `scripts/generate-manifest.py` can extract them into `modules.json`.

## Enforced Defaults

| Principle | Current Contract |
| --------- | ---------------- |
| TLS | Stateful services enforce TLS 1.2 minimum. |
| Network posture | Storage and Key Vault use default-deny network rules. SQL public network access is disabled. |
| Identity | Managed identities are preferred over client secrets. |
| Key protection | Key Vault soft delete and purge protection are always enabled. |
| Database protection | SQL Database TDE is enabled and Terraform destroy protection is set. |
| Least privilege | Role assignment blocks Owner by default. |
