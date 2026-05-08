variable "name" {
  description = "Name of the virtual network."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9][A-Za-z0-9_.-]{1,62}[A-Za-z0-9_]$", var.name))
    error_message = "Name must be 3-64 characters and use Azure virtual network-safe characters."
  }
}

variable "resource_group_name" {
  description = "Resource group name for the virtual network."
  type        = string
}

variable "location" {
  description = "Azure region for the virtual network."
  type        = string
}

variable "address_space" {
  description = "CIDR blocks assigned to the virtual network."
  type        = list(string)

  validation {
    condition     = length(var.address_space) > 0 && alltrue([for cidr in var.address_space : can(cidrhost(cidr, 0))])
    error_message = "address_space must contain at least one valid CIDR block."
  }
}

variable "dns_servers" {
  description = "Optional DNS server IP addresses."
  type        = list(string)
  default     = []
}

variable "subnets" {
  description = "Map of subnet definitions."
  type = map(object({
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))

  validation {
    condition     = length(var.subnets) > 0 && alltrue([for _, subnet in var.subnets : length(subnet.address_prefixes) > 0])
    error_message = "At least one subnet is required, and each subnet must have address prefixes."
  }
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
