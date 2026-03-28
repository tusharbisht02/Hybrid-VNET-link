output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "Resource Group name"
}

output "vnet_id" {
  value       = module.network.vnet_id
  description = "Virtual network ID"
}

output "vpn_gateway_public_ip" {
  value       = module.vpn_gateway.vpn_gateway_public_ip_address
  description = "Public IP address of the VPN gateway"
}

output "vpn_connection_status" {
  value       = module.vpn_gateway.vpn_connection_status
  description = "VPN connection provisioning status"
}

output "private_dns_zone_id" {
  value       = module.dns.private_dns_zone_id
  description = "Private DNS zone ID (if enabled)"
  condition   = var.enable_private_dns
}
