output "vm_id" {
  description = "Azure Linux virtual machine resource ID"
  value       = azurerm_linux_virtual_machine.this.id
}

output "vm_name" {
  description = "Name of the Linux virtual machine"
  value       = azurerm_linux_virtual_machine.this.name
}

output "private_ip_address" {
  description = "Private IP address of the virtual machine"
  value       = azurerm_network_interface.this.private_ip_address
}

output "public_ip_address" {
  description = "Public IP address if enabled"
  value       = var.enable_public_ip ? azurerm_public_ip.this[0].ip_address : null
}

output "nic_id" {
  description = "Network interface resource ID"
  value       = azurerm_network_interface.this.id
}

output "admin_username" {
  description = "Linux virtual machine administrator username"
  value       = var.admin_username
}
