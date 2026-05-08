mock_provider "azurerm" {}

run "plan_minimal" {
  command = plan

  variables {
    name                = "appsecurestore01"
    resource_group_name = "rg-app"
    location            = "eastus"
  }

  assert {
    condition     = azurerm_storage_account.this.min_tls_version == "TLS1_2"
    error_message = "Storage account must enforce TLS 1.2."
  }

  assert {
    condition     = azurerm_storage_account.this.allow_nested_items_to_be_public == false
    error_message = "Nested public item access must be disabled."
  }

  assert {
    condition     = azurerm_storage_account.this.network_rules[0].default_action == "Deny"
    error_message = "Storage network rules must default deny."
  }
}

run "rejects_invalid_name" {
  command = plan

  variables {
    name                = "InvalidStorageName"
    resource_group_name = "rg-app"
    location            = "eastus"
  }

  expect_failures = [var.name]
}
