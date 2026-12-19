variable "name" {
  description = "Name of the Linux virtual machine"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vm_size" {
  description = "Azure virtual machine SKU"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the network interface"
  type        = string
}

variable "admin_username" {
  description = "Linux administrator username"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key for authentication"
  type        = string
}

variable "os_disk_size_gb" {
  description = "OS disk size in GiB"
  type        = number
  default     = 128
}

variable "os_disk_storage_account_type" {
  description = "Managed OS disk storage type"
  type        = string
  default     = "StandardSSD_LRS"
}

variable "enable_public_ip" {
  description = "Whether to create a public IP"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
