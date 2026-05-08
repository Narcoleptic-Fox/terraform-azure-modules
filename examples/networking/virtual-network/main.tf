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

module "network" {
  source = "../../../modules/networking/virtual-network"

  name                = "app-vnet"
  resource_group_name = "rg-app-prod"
  location            = "eastus"
  address_space       = ["10.40.0.0/16"]

  subnets = {
    private = {
      address_prefixes  = ["10.40.1.0/24"]
      service_endpoints = ["Microsoft.Storage", "Microsoft.Sql"]
    }
  }
}
