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

module "assignment" {
  source = "../../../modules/primitives/role-assignment"

  scope                = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-prod"
  principal_id         = "11111111-1111-1111-1111-111111111111"
  role_definition_name = "Storage Blob Data Contributor"
}
