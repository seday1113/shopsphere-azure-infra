output "resource_group_name" {
  description = "ShopSphere resource group name"
  value       = module.resource_group.name
}

output "resource_group_id" {
  description = "ShopSphere resource group ID"
  value       = module.resource_group.id
}

output "vnet_id" {
  description = "ShopSphere virtual network ID"
  value       = module.networking.vnet_id
}

output "vnet_name" {
  description = "ShopSphere virtual network name"
  value       = module.networking.vnet_name
}

output "subnet_ids" {
  description = "ShopSphere subnet IDs"
  value       = module.networking.subnet_ids
}

output "aks_subnet_id" {
  description = "Subnet ID for AKS worker nodes"
  value       = module.networking.subnet_ids["snet-aks-shared"]
}

output "nsg_id" {
  description = "Network security group ID"
  value       = module.nsg.nsg_id
}

output "nsg_name" {
  description = "Network security group name"
  value       = module.nsg.nsg_name
}

output "kind_resource_group_name" {
  description = "Kind Kubernetes resource group name"
  value       = module.kind_resource_group.name
}

output "kind_vnet_id" {
  description = "Kind virtual network resource ID"
  value       = module.kind_networking.vnet_id
}

output "kind_subnet_id" {
  description = "Kind Kubernetes subnet resource ID"
  value       = module.kind_networking.subnet_ids["snet-kind"]
}

output "kind_nsg_id" {
  description = "Kind network security group resource ID"
  value       = module.kind_nsg.nsg_id
}

output "kind_vm_id" {
  description = "Kind Linux virtual machine resource ID"
  value       = module.kind_vm.vm_id
}

output "kind_vm_name" {
  description = "Kind Linux virtual machine name"
  value       = module.kind_vm.vm_name
}

output "kind_vm_private_ip" {
  description = "Kind Linux virtual machine private IP"
  value       = module.kind_vm.private_ip_address
}

output "kind_vm_public_ip" {
  description = "Kind Linux virtual machine public IP"
  value       = module.kind_vm.public_ip_address
}

output "kind_vm_admin_username" {
  description = "Kind Linux virtual machine administrator"
  value       = module.kind_vm.admin_username
}
