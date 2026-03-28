# Azure VPN Gateway module: public IP, gateway, and site-to-site connection
resource "azurerm_public_ip" "vpn_gateway" {
  name                = "${var.prefix}-${var.environment}-vpn-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Dynamic"
  sku                 = "Standard"

  tags = merge(var.tags, {
    component   = "vpn-public-ip"
    environment = var.environment
    prefix      = var.prefix
  })
}

resource "azurerm_virtual_network_gateway" "this" {
  name                = "${var.prefix}-${var.environment}-vpngw"
  location            = var.location
  resource_group_name = var.resource_group_name
  type                = "Vpn"
  vpn_type            = "RouteBased"
  sku                 = "VpnGw1"
  active_active       = false
  enable_bgp          = false

  ip_configuration {
    name                 = "vpngw-ipconfig"
    public_ip_address_id = azurerm_public_ip.vpn_gateway.id
    subnet_id            = var.gateway_subnet_id
  }

  tags = merge(var.tags, {
    component   = "vpn-gateway"
    environment = var.environment
    prefix      = var.prefix
  })
}

resource "azurerm_local_network_gateway" "onprem" {
  name                = "${var.prefix}-${var.environment}-local-gw"
  location            = var.location
  resource_group_name = var.resource_group_name
  gateway_address     = "203.0.113.1"
  address_space       = var.onprem_address_prefixes

  tags = merge(var.tags, {
    component   = "local-network-gateway"
    environment = var.environment
    prefix      = var.prefix
  })
}

resource "azurerm_virtual_network_gateway_connection" "s2s" {
  name                               = "${var.prefix}-${var.environment}-s2s-connection"
  location                           = var.location
  resource_group_name                = var.resource_group_name
  type                               = "IPsec"
  virtual_network_gateway_id         = azurerm_virtual_network_gateway.this.id
  local_network_gateway_id           = azurerm_local_network_gateway.onprem.id
  shared_key                         = var.shared_key
  enable_bgp                         = false
  use_policy_based_traffic_selectors = false

  tags = merge(var.tags, {
    component   = "vpn-connection"
    environment = var.environment
    prefix      = var.prefix
  })
}

output "vpn_gateway_public_ip_address" {
  value       = azurerm_public_ip.vpn_gateway.ip_address
  description = "Public IP address used by VPN Gateway"
}

output "vpn_gateway_id" {
  value = azurerm_virtual_network_gateway.this.id
}

output "local_network_gateway_id" {
  value = azurerm_local_network_gateway.onprem.id
}

output "vpn_connection_status" {
  value = azurerm_virtual_network_gateway_connection.s2s.connection_status
}
