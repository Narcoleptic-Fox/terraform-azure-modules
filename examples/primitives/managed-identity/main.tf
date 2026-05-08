terraform {
  required_version = ">= 1.9.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "identity" {
  source = "../../../modules/primitives/managed-identity"

  name                = "app-runner-id"
  resource_group_name = "rg-app-prod"
  location            = "eastus"
}
