resource "azurerm_log_analytics_workspace" "law" {
  name                = "law-banking-${var.environment}"
  location            = azurerm_resource_group.net.location
  resource_group_name = azurerm_resource_group.net.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_diagnostic_setting" "kv_diag" {
  name                       = "diag-kv-banking-${var.environment}"
  target_resource_id         = azurerm_key_vault.vault.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id

  enabled_log {
    category_group = "audit"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}

resource "azurerm_monitor_action_group" "sec_ops" {
  name                = "ag-banking-sec-${var.environment}"
  resource_group_name = azurerm_resource_group.net.name
  short_name          = "agbanksec"

  email_receiver {
    name          = "secops-email"
    email_address = var.alert_email
  }
}

resource "azurerm_monitor_activity_log_alert" "kv_delete" {
  name                = "alert-kv-delete-${var.environment}"
  resource_group_name = azurerm_resource_group.net.name
  location            = "global"
  scopes              = [azurerm_resource_group.net.id]
  description         = "Alerts when an Azure Key Vault is deleted in the networking resource group."

  criteria {
    category       = "Administrative"
    operation_name = "Microsoft.KeyVault/vaults/delete"
  }

  action {
    action_group_id = azurerm_monitor_action_group.sec_ops.id
  }
}
