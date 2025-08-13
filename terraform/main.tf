provider "azurerm" {
  features {}
  #subscription_id = data.azurerm_subscription.current.subscription_id
  subscription_id = var.azure_suscription_id
}
output "current_subscription_display_name" {
  value = data.azurerm_subscription.current.subscription_id

}

resource "random_integer" "rand" {
  min = var.random_min
  max = var.random_max
}

# # Desplegar en la region "eastus2"
# resource "azurerm_resource_group" "rg" {
#   name     = "rg-function-copy"
#   location = "eastus"
# } 

resource "azurerm_storage_account" "origin" {
  name                     = "${var.storage_origin_prefix}${random_integer.rand.result}"
  resource_group_name      = data.azurerm_resource_group.rg.name
  location                 = data.azurerm_resource_group.rg.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_replication_type
}

resource "azurerm_storage_account" "dest" {
  name                     = "${var.storage_dest_prefix}${random_integer.rand.result}"
  resource_group_name      = data.azurerm_resource_group.rg.name
  location                 = data.azurerm_resource_group.rg.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_replication_type
}

resource "azurerm_storage_container" "origin" {
  name                  = var.origin_container_name
  storage_account_id    = azurerm_storage_account.origin.id
  container_access_type = var.container_access_type
}

resource "azurerm_storage_container" "dest" {
  name                  = var.destination_container_name
  storage_account_id    = azurerm_storage_account.dest.id
  container_access_type = var.container_access_type
}

resource "azurerm_service_plan" "plan" {
  name                = var.service_plan_name
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location
  os_type             = var.service_plan_os_type
  sku_name            = var.service_plan_sku
}

resource "azurerm_linux_function_app" "func" {
  name                       = "${var.function_app_prefix}-${random_integer.rand.result}"
  resource_group_name        = data.azurerm_resource_group.rg.name
  location                   = data.azurerm_resource_group.rg.location
  service_plan_id            = azurerm_service_plan.plan.id
  storage_account_name       = azurerm_storage_account.origin.name
  storage_account_access_key = azurerm_storage_account.origin.primary_access_key

  identity {
    type = "SystemAssigned"
  }

  site_config {
    application_stack {
      python_version = var.python_version
    }
  }

  app_settings = {
    AzureWebJobsStorage      = azurerm_storage_account.origin.primary_connection_string
    ORIGIN_CONTAINER         = azurerm_storage_container.origin.name
    DESTINATION_CONTAINER    = azurerm_storage_container.dest.name
    DESTINATION_CONNECTION   = azurerm_storage_account.dest.primary_connection_string
    FUNCTIONS_WORKER_RUNTIME = var.functions_worker_runtime
  }
}
