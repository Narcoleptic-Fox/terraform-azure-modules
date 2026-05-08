mock_provider "azurerm" {}

run "plan_minimal" {
  command = plan

  variables {
    name                = "app-prod-kv"
    resource_group_name = "rg-app"
    location            = "eastus"
    tenant_id           = "00000000-0000-0000-0000-000000000000"
  }

  assert {
    condition     = azurerm_key_vault.this.purge_protection_enabled == true
    error_message = "Key Vault purge protection must be enabled."
  }

  assert {
    condition     = azurerm_key_vault.this.rbac_authorization_enabled == true
    error_message = "Key Vault RBAC authorization must be enabled."
  }

  assert {
    condition     = azurerm_key_vault.this.network_acls[0].default_action == "Deny"
    error_message = "Key Vault network ACLs must default deny."
  }
}

run "rejects_low_soft_delete_retention" {
  command = plan

  variables {
    name                       = "app-prod-kv"
    resource_group_name        = "rg-app"
    location                   = "eastus"
    tenant_id                  = "00000000-0000-0000-0000-000000000000"
    soft_delete_retention_days = 3
  }

  expect_failures = [var.soft_delete_retention_days]
}
