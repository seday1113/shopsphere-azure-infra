variable "name" {
  description = "Name of the Azure resource group"
  type        = string
  nullable    = false
}

variable "location" {
  description = "Azure region for the resource group"
  type        = string
  nullable    = false
}

variable "tags" {
  description = "Tags assigned to the resource group"
  type        = map(string)
  default     = {}
}
