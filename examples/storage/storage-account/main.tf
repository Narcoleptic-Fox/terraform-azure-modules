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

module "storage" {
  source = "../../../modules/storage/storage-account"

  name                = "appsecurestore01"
  resource_group_name = "rg-app-prod"
  location            = "eastus"
}
