mock_provider "azurerm" {}

run "plan_minimal" {
  command = plan

  variables {
    name                = "app-vnet"
    resource_group_name = "rg-app"
    location            = "eastus"
    address_space       = ["10.40.0.0/16"]
    subnets = {
      private = {
        address_prefixes  = ["10.40.1.0/24"]
        service_endpoints = ["Microsoft.Storage"]
      }
    }
  }

  assert {
    condition     = azurerm_virtual_network.this.name == "app-vnet"
    error_message = "Virtual network name should match."
  }

  assert {
    condition     = length(azurerm_subnet.this) == 1
    error_message = "One subnet should be created."
  }

  assert {
    condition     = length(azurerm_network_security_group.this) == 1
    error_message = "Each subnet should get a network security group."
  }
}

run "rejects_empty_subnets" {
  command = plan

  variables {
    name                = "app-vnet"
    resource_group_name = "rg-app"
    location            = "eastus"
    address_space       = ["10.40.0.0/16"]
    subnets             = {}
  }

  expect_failures = [var.subnets]
}
