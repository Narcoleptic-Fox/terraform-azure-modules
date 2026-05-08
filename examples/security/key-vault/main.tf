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

module "key_vault" {
  source = "../../../modules/security/key-vault"

  name                = "app-prod-kv"
  resource_group_name = "rg-app-prod"
  location            = "eastus"
  tenant_id           = "00000000-0000-0000-0000-000000000000"
}
