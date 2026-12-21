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

variable "management_ssh_cidr" {
  description = "Trusted management IPv4 CIDR allowed for SSH access"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.management_ssh_cidr)) &&
      endswith(var.management_ssh_cidr, "/32")
    )
    error_message = "Management SSH CIDR must be a valid IPv4 /32 address."
  }
}

variable "application_access_cidr" {
  description = "Trusted client IPv4 CIDR allowed for ShopSphere HTTPS access"
  type        = string
  default     = null

  validation {
    condition = var.application_access_cidr == null ? true : (
      can(cidrnetmask(var.application_access_cidr)) &&
      endswith(var.application_access_cidr, "/32")
    )
    error_message = "Application access CIDR must be a valid IPv4 /32 address."
  }
}

variable "enable_http_ingress" {
  description = "Enable public HTTP ingress for ACME certificate validation"
  type        = bool
  default     = false
}


variable "qa_runner_access_cidr" {
  description = "Trusted runner IPv4 CIDR allowed for QA HTTPS validation"
  type        = string
  default     = null

  validation {
    condition = var.qa_runner_access_cidr == null ? true : (
      can(cidrnetmask(var.qa_runner_access_cidr)) &&
      endswith(var.qa_runner_access_cidr, "/32")
    )
    error_message = "QA runner access CIDR must be a valid IPv4 /32 address."
  }
}

variable "enable_qa_runner_ssh" {
  description = "Enable restricted SSH access for QA release verification"
  type        = bool
  default     = false
}
