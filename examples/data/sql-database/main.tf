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

module "sql" {
  source = "../../../modules/data/sql-database"

  server_name             = "app-prod-sql"
  database_name           = "appdb"
  resource_group_name     = "rg-app-prod"
  location                = "eastus"
  tenant_id               = "00000000-0000-0000-0000-000000000000"
  azuread_admin_login     = "db-admin"
  azuread_admin_object_id = "11111111-1111-1111-1111-111111111111"
}
