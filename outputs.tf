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
