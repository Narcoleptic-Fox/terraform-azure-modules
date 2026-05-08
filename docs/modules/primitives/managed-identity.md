# managed identity

```hcl
module "identity" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/primitives/managed-identity?ref=v0.1.0"
  # ...
}
```

Creates a user-assigned managed identity for secretless workload authentication.
