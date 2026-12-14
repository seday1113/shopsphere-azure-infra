variable "name" {
  description = "User-assigned managed identity name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the managed identity"
  type        = string
}

variable "location" {
  description = "Azure region for the managed identity"
  type        = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
