variable "name" {
  description = "Network security group name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the NSG"
  type        = string
}

variable "location" {
  description = "Azure region for the NSG"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID to associate with the NSG"
  type        = string
}

variable "security_rules" {
  description = "Custom network security rules"

  type = map(object({
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))

  default = {}
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
