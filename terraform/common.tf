data "azurerm_subscription" "current" {}

data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

# locals {
#   rg_name  = "rg-gmaldonado"
#   location = "East US 2"
# }
