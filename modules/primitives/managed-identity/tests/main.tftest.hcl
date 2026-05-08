mock_provider "azurerm" {}

run "plan_minimal" {
  command = plan

  variables {
    name                = "app-runner-id"
    resource_group_name = "rg-app"
    location            = "eastus"
  }

  assert {
    condition     = azurerm_user_assigned_identity.this.name == "app-runner-id"
    error_message = "Managed identity name should match input."
  }
}

run "rejects_short_name" {
  command = plan

  variables {
    name                = "id"
    resource_group_name = "rg-app"
    location            = "eastus"
  }

  expect_failures = [var.name]
}
