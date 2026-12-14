variable "name" {
  description = "Globally unique Azure Key Vault name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the Key Vault"
  type        = string
}

variable "location" {
  description = "Azure region for the Key Vault"
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID"
  type        = string
}

variable "sku_name" {
  description = "Key Vault pricing tier"
  type        = string
  default     = "standard"
}

variable "soft_delete_retention_days" {
  description = "Retention period for deleted vault and objects"
  type        = number
  default     = 7
}

variable "purge_protection_enabled" {
  description = "Prevent permanent deletion during retention period"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
