terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.72.0"
    }
  }
}

provider "azurerm" {
  features {}
}


# resource "azurerm_resource_group" "rgs" {

#   for_each = {
#     narayan1 = "westus"
#     narayan2 = "eastus"
#     narayan3 = "centralus"
#   }

#   name     = each.key
#   location = each.value
# }

resource "azurerm_resource_group" "rgs" {

  for_each = var.resource_groups

  name     = each.key
 location = each.value
}
