output "resource_group_id" {
  description = "Resource Group ID"
  value       = module.resource_group.resource_group_id
}

output "resource_group_name" {
  description = "Resource Group Name"
  value       = module.resource_group.resource_group_name
}

output "storage_account_id" {
  description = "Storage Account ID"
  value       = module.storage_account.storage_account_id
}

output "storage_account_name" {
  description = "Storage Account Name"
  value       = module.storage_account.storage_account_name
}

output "storage_account_primary_blob_endpoint" {
  description = "Primary Blob Endpoint"
  value       = module.storage_account.primary_blob_endpoint
}
