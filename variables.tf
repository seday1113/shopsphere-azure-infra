variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
  nullable    = false
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "shopsphere"
}

variable "environment" {
  description = "Infrastructure environment"
  type        = string
  default     = "shared"

  validation {
    condition     = contains(["shared", "dev", "qa", "prod"], var.environment)
    error_message = "Environment must be shared, dev, qa or prod."
  }
}

variable "location" {
  description = "Azure region for infrastructure deployment"
  type        = string
  default     = "eastus"
}
