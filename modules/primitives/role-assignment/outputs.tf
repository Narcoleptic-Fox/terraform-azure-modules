output "id" {
  description = "Role assignment ID."
  value       = azurerm_role_assignment.this.id
}

output "scope" {
  description = "Role assignment scope."
  value       = azurerm_role_assignment.this.scope
}

output "principal_id" {
  description = "Principal ID assigned the role."
  value       = azurerm_role_assignment.this.principal_id
}

output "role_definition_name" {
  description = "Role definition name."
  value       = azurerm_role_assignment.this.role_definition_name
}
