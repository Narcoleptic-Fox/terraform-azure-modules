# ---------------------------------------------------------------------------------------------------------------------
# AZURE STORAGE ACCOUNT
# Composite module: Storage account + TLS enforcement + private network posture + retention
#
# Security enforcements (not configurable):
#   - TLS 1.2 minimum and HTTPS-only traffic
#   - Public blob access and nested public items disabled
#   - Network rules default deny
#   - Blob and container soft delete retention enabled
# ---------------------------------------------------------------------------------------------------------------------

resource "azurerm_storage_account" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  public_network_access_enabled   = true
  shared_access_key_enabled       = false

  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = var.delete_retention_days
    }

    container_delete_retention_policy {
      days = var.delete_retention_days
    }
  }

  network_rules {
    default_action             = "Deny"
    bypass                     = ["AzureServices"]
    ip_rules                   = var.allowed_ip_rules
    virtual_network_subnet_ids = var.virtual_network_subnet_ids
  }

  tags = var.tags
}
