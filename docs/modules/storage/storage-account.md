# storage account

```hcl
module "storage" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/storage/storage-account?ref=v0.1.0"
  # ...
}
```

Creates a hardened Azure Storage Account with TLS 1.2, public access disabled, retention, and default-deny network rules.
