resource "azurerm_log_analytics_workspace" "law" {
  name                = "law-banking-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_action_group" "sec_ops" {
  name                = "ag-banking-sec-${var.environment}"
  resource_group_name = var.resource_group_name
  short_name          = "agbanksec"

  email_receiver {
    name          = "secops-email"
    email_address = var.alert_email
  }
}

resource "azurerm_monitor_activity_log_alert" "kv_delete" {
  name                = "alert-kv-delete-${var.environment}"
  resource_group_name = var.resource_group_name
  location            = "global"
  scopes              = [var.resource_group_id]
  description         = "Alerts when an Azure Key Vault is deleted in the resource group."

  criteria {
    category       = "Administrative"
    operation_name = "Microsoft.KeyVault/vaults/delete"
  }

  action {
    action_group_id = azurerm_monitor_action_group.sec_ops.id
  }
}
