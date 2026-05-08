mock_provider "azurerm" {}

run "plan_minimal" {
  command = plan

  variables {
    scope                = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app"
    principal_id         = "11111111-1111-1111-1111-111111111111"
    role_definition_name = "Storage Blob Data Contributor"
  }

  assert {
    condition     = azurerm_role_assignment.this.role_definition_name == "Storage Blob Data Contributor"
    error_message = "Role definition name should match input."
  }
}

run "rejects_owner_by_default" {
  command = plan

  variables {
    scope                = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app"
    principal_id         = "11111111-1111-1111-1111-111111111111"
    role_definition_name = "Owner"
  }

  expect_failures = [var.role_definition_name]
}

run "allows_reviewed_owner" {
  command = plan

  variables {
    scope                = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app"
    principal_id         = "11111111-1111-1111-1111-111111111111"
    role_definition_name = "Owner"
    allow_owner          = true
  }

  assert {
    condition     = azurerm_role_assignment.this.role_definition_name == "Owner"
    error_message = "Owner should be allowed only when allow_owner is true."
  }
}
