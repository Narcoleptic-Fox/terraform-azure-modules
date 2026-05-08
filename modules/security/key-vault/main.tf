# ---------------------------------------------------------------------------------------------------------------------
# AZURE KEY VAULT
# Composite module: Key Vault + RBAC + purge protection + restricted network ACLs
#
# Security enforcements (not configurable):
#   - RBAC authorization enabled instead of inline access policies
#   - Soft delete and purge protection enabled
#   - Public network access remains gated by default-deny network ACLs
#   - Disk encryption support enabled for platform integrations
# ---------------------------------------------------------------------------------------------------------------------

resource "azurerm_key_vault" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  tenant_id           = var.tenant_id
  sku_name            = var.sku_name

  enabled_for_disk_encryption   = true
  rbac_authorization_enabled    = true
  purge_protection_enabled      = true
  soft_delete_retention_days    = var.soft_delete_retention_days
  public_network_access_enabled = true

  network_acls {
    default_action             = "Deny"
    bypass                     = "AzureServices"
    ip_rules                   = var.allowed_ip_rules
    virtual_network_subnet_ids = var.virtual_network_subnet_ids
  }

  tags = var.tags
}
