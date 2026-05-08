variable "scope" {
  description = "Azure scope for the role assignment."
  type        = string

  validation {
    condition     = startswith(var.scope, "/subscriptions/")
    error_message = "scope must be an Azure resource ID beginning with /subscriptions/."
  }
}

variable "principal_id" {
  description = "Principal object ID receiving the role."
  type        = string
}

variable "role_definition_name" {
  description = "Built-in or custom role definition name."
  type        = string

  validation {
    condition     = var.allow_owner || lower(var.role_definition_name) != "owner"
    error_message = "Owner grants are blocked by default. Set allow_owner = true only for explicitly reviewed bootstrap use."
  }
}

variable "allow_owner" {
  description = "Explicitly allow the Owner role assignment."
  type        = bool
  default     = false
}

variable "skip_service_principal_aad_check" {
  description = "Whether to skip Azure AD checks for service principals."
  type        = bool
  default     = false
}
