# key vault

```hcl
module "key_vault" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/security/key-vault?ref=v0.1.0"
  # ...
}
```

Creates a Key Vault with RBAC, soft delete, purge protection, and default-deny network ACLs.
