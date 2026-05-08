mock_provider "azurerm" {}

run "plan_minimal" {
  command = plan

  variables {
    server_name             = "app-prod-sql"
    database_name           = "appdb"
    resource_group_name     = "rg-app"
    location                = "eastus"
    tenant_id               = "00000000-0000-0000-0000-000000000000"
    azuread_admin_login     = "db-admin"
    azuread_admin_object_id = "11111111-1111-1111-1111-111111111111"
  }

  assert {
    condition     = azurerm_mssql_server.this.minimum_tls_version == "1.2"
    error_message = "SQL Server must enforce TLS 1.2."
  }

  assert {
    condition     = azurerm_mssql_server.this.public_network_access_enabled == false
    error_message = "SQL Server public network access must be disabled."
  }

  assert {
    condition     = azurerm_mssql_database.this.transparent_data_encryption_enabled == true
    error_message = "SQL Database TDE must be enabled."
  }
}

run "rejects_small_database" {
  command = plan

  variables {
    server_name             = "app-prod-sql"
    database_name           = "appdb"
    resource_group_name     = "rg-app"
    location                = "eastus"
    tenant_id               = "00000000-0000-0000-0000-000000000000"
    azuread_admin_login     = "db-admin"
    azuread_admin_object_id = "11111111-1111-1111-1111-111111111111"
    max_size_gb             = 0
  }

  expect_failures = [var.max_size_gb]
}
