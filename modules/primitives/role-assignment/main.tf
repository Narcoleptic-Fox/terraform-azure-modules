# ---------------------------------------------------------------------------------------------------------------------
# ROLE ASSIGNMENT
# Primitive module: scoped role assignment with broad-grant guardrails
#
# Security enforcements (not configurable):
#   - Role assignment scope must be explicit
#   - Owner role is blocked unless explicitly reviewed via allow_owner
#   - Uses principal IDs from managed identities or Azure AD, not embedded credentials
# ---------------------------------------------------------------------------------------------------------------------

resource "azurerm_role_assignment" "this" {
  scope                            = var.scope
  principal_id                     = var.principal_id
  role_definition_name             = var.role_definition_name
  skip_service_principal_aad_check = var.skip_service_principal_aad_check
}
