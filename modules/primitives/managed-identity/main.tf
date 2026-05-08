# ---------------------------------------------------------------------------------------------------------------------
# USER-ASSIGNED MANAGED IDENTITY
# Primitive module: identity for workload authentication without client secrets
#
# Security enforcements (not configurable):
#   - Uses managed identity instead of client secrets
#   - Emits principal and client identifiers only; no credentials are created
#   - Tags propagate for ownership and audit tracking
# ---------------------------------------------------------------------------------------------------------------------

resource "azurerm_user_assigned_identity" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}
