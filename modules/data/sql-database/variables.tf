variable "server_name" {
  description = "Globally unique Azure SQL Server name."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.server_name))
    error_message = "server_name must be 3-63 lowercase alphanumeric or hyphen characters."
  }
}

variable "database_name" {
  description = "Azure SQL database name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name for SQL resources."
  type        = string
}

variable "location" {
  description = "Azure region for SQL resources."
  type        = string
}

variable "tenant_id" {
  description = "Azure AD tenant ID."
  type        = string
}

variable "azuread_admin_login" {
  description = "Azure AD administrator login display name."
  type        = string
}

variable "azuread_admin_object_id" {
  description = "Azure AD object ID for the SQL administrator."
  type        = string
}

variable "sku_name" {
  description = "Database SKU name."
  type        = string
  default     = "S0"
}

variable "max_size_gb" {
  description = "Maximum database size in GB."
  type        = number
  default     = 32

  validation {
    condition     = var.max_size_gb >= 1
    error_message = "max_size_gb must be at least 1."
  }
}

variable "zone_redundant" {
  description = "Whether to enable zone redundancy for supported SKUs."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
