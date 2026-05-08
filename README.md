# terraform-azure-modules

Security-first, opinionated Terraform modules for Azure. This repository follows the shared Narcoleptic-Fox module manifest contract used by the AWS, GCP, and Supabase module repositories.

## Usage

```hcl
module "network" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/networking/virtual-network?ref=v0.1.0"

  name                = "app-vnet"
  resource_group_name = "rg-app-prod"
  location            = "eastus"
  address_space       = ["10.40.0.0/16"]

  subnets = {
    private = {
      address_prefixes  = ["10.40.1.0/24"]
      service_endpoints = ["Microsoft.Storage", "Microsoft.Sql"]
    }
  }
}
```

## Requirements

| Name | Version |
| ---- | ------- |
| Terraform | >= 1.9.0 |
| AzureRM Provider | >= 4.0 |

## Modules

| Module | Description |
| ------ | ----------- |
| [networking/virtual-network](./modules/networking/virtual-network) | Virtual network with subnets and default NSG guardrails. |
| [storage/storage-account](./modules/storage/storage-account) | Storage account with TLS 1.2, private network posture, and public access disabled. |
| [security/key-vault](./modules/security/key-vault) | Key Vault with purge protection, RBAC, soft delete, and restricted network ACLs. |
| [data/sql-database](./modules/data/sql-database) | Azure SQL server and database with TLS 1.2, no public access, TDE, and destroy protection. |
| [primitives/managed-identity](./modules/primitives/managed-identity) | User-assigned managed identity for workload auth without secrets. |
| [primitives/role-assignment](./modules/primitives/role-assignment) | Scoped role assignment with validation against broad owner grants. |

## Generated References

- [MODULES.md](./MODULES.md) is the compact module catalog for automation and AI-assisted lookup.
- [modules.json](./modules.json) is the machine-readable manifest shared with the other provider repos.

Run:

```bash
python scripts/generate-manifest.py
```

## License

MIT
