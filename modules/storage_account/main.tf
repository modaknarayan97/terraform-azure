resource "azurerm_storage_account" "storage" {
  name                     = "${replace(lower(var.project_name), "-", "")}${var.environment}sa"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  https_traffic_only_enabled = true

  tags = var.tags
}

resource "azurerm_storage_container" "default" {
  name                  = "default"
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private"
}
