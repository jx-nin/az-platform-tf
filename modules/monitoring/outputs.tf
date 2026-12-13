output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.law.id
}

output "action_group_id" {
  value = azurerm_monitor_action_group.sec_ops.id
}
