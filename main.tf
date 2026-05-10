module "resource_group" {
  source = "./modules/resource_group"

  name       = local.rg_name
  location   = var.location
  environment = var.environment
  project_name = var.project_name
  tags       = local.tags
}

module "storage_account" {
  source = "./modules/storage_account"

  resource_group_name  = module.resource_group.resource_group_name
  resource_group_id    = module.resource_group.resource_group_id
  location             = var.location
  environment          = var.environment
  project_name         = var.project_name
  account_tier         = var.storage_account_tier
  account_replication_type = var.storage_account_replication
  tags                 = local.tags
}

locals {
  rg_name = "${var.project_name}-${var.environment}-rg"
  tags = merge(
    var.tags,
    {
      Environment = var.environment
      Project     = var.project_name
    }
  )
}
