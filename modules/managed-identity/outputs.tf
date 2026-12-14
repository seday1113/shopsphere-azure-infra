output "identity_id" {
  description = "User-assigned managed identity resource ID"
  value       = azurerm_user_assigned_identity.this.id
}

output "client_id" {
  description = "Managed identity client ID"
  value       = azurerm_user_assigned_identity.this.client_id
}

output "principal_id" {
  description = "Managed identity principal ID"
  value       = azurerm_user_assigned_identity.this.principal_id
}

output "identity_name" {
  description = "User-assigned managed identity name"
  value       = azurerm_user_assigned_identity.this.name
}
