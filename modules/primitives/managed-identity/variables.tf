variable "name" {
  description = "User-assigned managed identity name."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9][A-Za-z0-9_.-]{1,126}[A-Za-z0-9_]$", var.name))
    error_message = "Managed identity name must be 3-128 characters and use Azure-safe characters."
  }
}

variable "resource_group_name" {
  description = "Resource group name for the managed identity."
  type        = string
}

variable "location" {
  description = "Azure region for the managed identity."
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
