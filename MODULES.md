# terraform-azure-modules - AI Reference

> Security-first Terraform modules for Azure.
> Repo: https://github.com/Narcoleptic-Fox/terraform-azure-modules
> Docs: https://narcoleptic-fox.github.io/terraform-azure-modules
> Terraform >= 1.9.0 | AzureRM Provider >= 4.0

## Module Catalog

### Data

**sql-database** - `modules/data/sql-database`
  Source: `git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/data/sql-database?ref=v0.1.0`
  Required: `server_name  database_name  resource_group_name  location  tenant_id  azuread_admin_login  azuread_admin_object_id`
  Outputs: `server_id  server_name  fully_qualified_domain_name  database_id  database_name`
  Enforced: Azure AD-only authentication; no SQL admin password input  TLS 1.2 minimum and public network access disabled  Transparent Data Encryption enabled

### Networking

**virtual-network** - `modules/networking/virtual-network`
  Source: `git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/networking/virtual-network?ref=v0.1.0`
  Required: `name  resource_group_name  location  address_space  subnets`
  Outputs: `id  name  subnet_ids  network_security_group_ids`
  Enforced: Custom address space is required; no implicit default network  Each subnet is associated with a network security group  Network security groups are deny-by-default until callers add explicit rules outside the module

### Primitives

**managed-identity** - `modules/primitives/managed-identity`
  Source: `git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/primitives/managed-identity?ref=v0.1.0`
  Required: `name  resource_group_name  location`
  Outputs: `id  name  client_id  principal_id  tenant_id`
  Enforced: Uses managed identity instead of client secrets  Emits principal and client identifiers only; no credentials are created  Tags propagate for ownership and audit tracking

**role-assignment** - `modules/primitives/role-assignment`
  Source: `git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/primitives/role-assignment?ref=v0.1.0`
  Required: `scope  principal_id  role_definition_name`
  Outputs: `id  scope  principal_id  role_definition_name`
  Enforced: Role assignment scope must be explicit  Owner role is blocked unless explicitly reviewed via allow_owner  Uses principal IDs from managed identities or Azure AD, not embedded credentials

### Security

**key-vault** - `modules/security/key-vault`
  Source: `git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/security/key-vault?ref=v0.1.0`
  Required: `name  resource_group_name  location  tenant_id`
  Outputs: `id  name  vault_uri  tenant_id`
  Enforced: RBAC authorization enabled instead of inline access policies  Soft delete and purge protection enabled  Public network access remains gated by default-deny network ACLs

### Storage

**storage-account** - `modules/storage/storage-account`
  Source: `git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/storage/storage-account?ref=v0.1.0`
  Required: `name  resource_group_name  location`
  Outputs: `id  name  primary_blob_endpoint  primary_dfs_endpoint`
  Enforced: TLS 1.2 minimum and HTTPS-only traffic  Public blob access and nested public items disabled  Network rules default deny

## Common Wiring Patterns

```
Virtual network:      module.network.id, module.network.subnet_ids
Storage account:      module.storage.id, module.storage.primary_blob_endpoint
Key Vault:            module.key_vault.id, module.key_vault.vault_uri
SQL Database:         module.sql.server_id, module.sql.database_id
Managed identity:     module.identity.principal_id, module.identity.client_id
Role assignment:      module.assignment.id
```

## Security (Always Enforced)

- TLS 1.2 minimum on stateful services
- Storage public access disabled and network default deny
- Key Vault soft delete and purge protection
- SQL public network access disabled and TDE enabled
- Managed identities instead of client secrets
- Role assignments reject broad Owner grants by default
