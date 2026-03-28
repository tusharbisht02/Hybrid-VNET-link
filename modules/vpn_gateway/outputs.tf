output "vpn_gateway_public_ip_address" { value = azurerm_public_ip.vpn_gateway.ip_address }
output "vpn_gateway_id" { value = azurerm_virtual_network_gateway.this.id }
output "local_network_gateway_id" { value = azurerm_local_network_gateway.onprem.id }
output "vpn_connection_status" { value = azurerm_virtual_network_gateway_connection.s2s.connection_status }
