variable "name" {
  description = "Globally unique Azure container registry name"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{5,50}$", var.name))
    error_message = "ACR name must contain 5 to 50 lowercase alphanumeric characters."
  }
}

variable "resource_group_name" {
  description = "Resource group containing the container registry"
  type        = string
}

variable "location" {
  description = "Azure region for the container registry"
  type        = string
}

variable "sku" {
  description = "Azure container registry pricing tier"
  type        = string
  default     = "Basic"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku)
    error_message = "ACR SKU must be Basic, Standard or Premium."
  }
}

variable "admin_enabled" {
  description = "Enable container registry admin credentials"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
