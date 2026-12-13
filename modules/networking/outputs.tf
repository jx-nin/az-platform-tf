output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "snet_app_id" {
  value = azurerm_subnet.app.id
}

output "snet_pe_id" {
  value = azurerm_subnet.private_endpoints.id
}
