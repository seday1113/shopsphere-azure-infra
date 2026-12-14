output "acr_id" {
  description = "Azure container registry resource ID"
  value       = azurerm_container_registry.this.id
}

output "acr_name" {
  description = "Azure container registry name"
  value       = azurerm_container_registry.this.name
}

output "login_server" {
  description = "Azure container registry login server"
  value       = azurerm_container_registry.this.login_server
}
