output "key_vault_id" {
  description = "Azure Key Vault resource ID"
  value       = azurerm_key_vault.this.id
}

output "key_vault_name" {
  description = "Azure Key Vault name"
  value       = azurerm_key_vault.this.name
}

output "vault_uri" {
  description = "Azure Key Vault URI"
  value       = azurerm_key_vault.this.vault_uri
}
