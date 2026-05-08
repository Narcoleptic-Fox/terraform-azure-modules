# Getting Started

Reference modules directly from GitHub:

```hcl
module "identity" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/primitives/managed-identity?ref=v0.1.0"

  name                = "app-runner-id"
  resource_group_name = "rg-app-prod"
  location            = "eastus"
}
```

Each module pins Terraform `>= 1.9.0` and AzureRM provider `>= 4.0`.

## Local Checks

```bash
terraform fmt -recursive
python scripts/generate-manifest.py
```
