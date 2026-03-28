output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "vnet_name" {
  value = azurerm_virtual_network.this.name
}

output "application_subnet_id" {
  value = azurerm_subnet.application.id
}

output "gateway_subnet_id" {
  value = azurerm_subnet.gateway.id
}
