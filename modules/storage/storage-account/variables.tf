variable "name" {
  description = "Globally unique storage account name."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "Storage account name must be 3-24 lowercase alphanumeric characters."
  }
}

variable "resource_group_name" {
  description = "Resource group name for the storage account."
  type        = string
}

variable "location" {
  description = "Azure region for the storage account."
  type        = string
}

variable "account_tier" {
  description = "Storage account tier."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Standard", "Premium"], var.account_tier)
    error_message = "account_tier must be Standard or Premium."
  }
}

variable "account_replication_type" {
  description = "Replication type for the storage account."
  type        = string
  default     = "ZRS"

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"], var.account_replication_type)
    error_message = "account_replication_type must be a valid Azure Storage replication option."
  }
}

variable "allowed_ip_rules" {
  description = "Public IPv4 allowlist for storage network rules."
  type        = list(string)
  default     = []
}

variable "virtual_network_subnet_ids" {
  description = "Subnet IDs allowed to reach the storage account."
  type        = list(string)
  default     = []
}

variable "delete_retention_days" {
  description = "Days to retain deleted blobs and containers."
  type        = number
  default     = 30

  validation {
    condition     = var.delete_retention_days >= 7 && var.delete_retention_days <= 365
    error_message = "delete_retention_days must be between 7 and 365."
  }
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
