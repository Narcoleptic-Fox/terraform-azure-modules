# role assignment

```hcl
module "assignment" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/primitives/role-assignment?ref=v0.1.0"
  # ...
}
```

Creates a scoped Azure role assignment and blocks Owner grants by default.
