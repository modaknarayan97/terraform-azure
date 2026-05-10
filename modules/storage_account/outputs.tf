output "storage_account_id" {
  description = "Storage Account ID"
  value       = azurerm_storage_account.storage.id
}

output "storage_account_name" {
  description = "Storage Account Name"
  value       = azurerm_storage_account.storage.name
}

output "primary_blob_endpoint" {
  description = "Primary Blob Endpoint"
  value       = azurerm_storage_account.storage.primary_blob_endpoint
}

output "storage_container_name" {
  description = "Default Storage Container Name"
  value       = azurerm_storage_container.default.name
}
