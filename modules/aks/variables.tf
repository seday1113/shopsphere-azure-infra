variable "name" {
  description = "AKS cluster name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the AKS cluster"
  type        = string
}

variable "location" {
  description = "Azure region for the AKS cluster"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS cluster"
  type        = string
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for AKS worker nodes"
  type        = string
}

variable "identity_id" {
  description = "User-assigned control plane identity resource ID"
  type        = string
}

variable "node_vm_size" {
  description = "Azure VM size for AKS worker nodes"
  type        = string
}

variable "node_count" {
  description = "Initial number of worker nodes"
  type        = number
  default     = 2
}

variable "min_count" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 2
}

variable "max_count" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "os_disk_size_gb" {
  description = "Worker node OS disk size in GB"
  type        = number
  default     = 64
}

variable "pod_cidr" {
  description = "Azure CNI Overlay pod CIDR"
  type        = string
  default     = "10.244.0.0/16"
}

variable "service_cidr" {
  description = "Kubernetes service CIDR"
  type        = string
  default     = "10.96.0.0/16"
}

variable "dns_service_ip" {
  description = "Kubernetes DNS service IP"
  type        = string
  default     = "10.96.0.10"
}

variable "sku_tier" {
  description = "AKS cluster pricing tier"
  type        = string
  default     = "Free"
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
