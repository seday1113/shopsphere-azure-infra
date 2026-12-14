variable "name" {
  description = "Azure virtual network name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the virtual network"
  type        = string
}

variable "location" {
  description = "Azure region for networking resources"
  type        = string
}

variable "address_space" {
  description = "Virtual network address spaces"
  type        = list(string)
}

variable "subnets" {
  description = "Subnets to create inside the virtual network"
  type = map(object({
    address_prefixes = list(string)
  }))
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
