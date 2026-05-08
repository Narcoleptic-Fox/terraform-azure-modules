# ---------------------------------------------------------------------------------------------------------------------
# AZURE SQL DATABASE
# Composite module: SQL server + database with Azure AD auth and private posture
#
# Security enforcements (not configurable):
#   - Azure AD-only authentication; no SQL admin password input
#   - TLS 1.2 minimum and public network access disabled
#   - Transparent Data Encryption enabled
#   - Terraform destroy protection on the database
# ---------------------------------------------------------------------------------------------------------------------

resource "azurerm_mssql_server" "this" {
  name                = var.server_name
  resource_group_name = var.resource_group_name
  location            = var.location
  version             = "12.0"

  minimum_tls_version                  = "1.2"
  public_network_access_enabled        = false
  outbound_network_restriction_enabled = true

  azuread_administrator {
    login_username              = var.azuread_admin_login
    object_id                   = var.azuread_admin_object_id
    tenant_id                   = var.tenant_id
    azuread_authentication_only = true
  }

  tags = var.tags
}

resource "azurerm_mssql_database" "this" {
  name      = var.database_name
  server_id = azurerm_mssql_server.this.id

  sku_name                            = var.sku_name
  max_size_gb                         = var.max_size_gb
  zone_redundant                      = var.zone_redundant
  transparent_data_encryption_enabled = true

  tags = var.tags

  lifecycle {
    prevent_destroy = true
  }
}
