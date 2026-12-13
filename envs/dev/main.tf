resource "azurerm_resource_group" "main" {
  name     = "rg-banking-net-${var.environment}"
  location = var.location
}

module "networking" {
  source = "../../modules/networking"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  environment         = var.environment
}

module "monitoring" {
  source = "../../modules/monitoring"

  resource_group_name = azurerm_resource_group.main.name
  resource_group_id   = azurerm_resource_group.main.id
  location            = azurerm_resource_group.main.location
  environment         = var.environment
  alert_email         = var.alert_email
}

module "keyvault" {
  source = "../../modules/keyvault"

  resource_group_name        = azurerm_resource_group.main.name
  location                   = azurerm_resource_group.main.location
  environment                = var.environment
  name_suffix                = var.kv_name_suffix
  vnet_id                    = module.networking.vnet_id
  private_endpoint_subnet_id = module.networking.snet_pe_id
  log_analytics_workspace_id = module.monitoring.log_analytics_workspace_id
}
