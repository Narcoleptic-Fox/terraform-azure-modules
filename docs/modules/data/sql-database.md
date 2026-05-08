# sql database

```hcl
module "sql" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/data/sql-database?ref=v0.1.0"
  # ...
}
```

Creates an Azure SQL Server and database with Azure AD-only auth, TLS 1.2, no public network access, and TDE.
