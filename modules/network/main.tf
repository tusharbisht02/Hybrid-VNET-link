# Networking module: VNet + subnets + NSG associations
resource "azurerm_virtual_network" "this" {
  name                = "${var.prefix}-${var.environment}-vnet"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_address_space

  tags = merge(var.tags, {
    component   = "vnet"
    environment = var.environment
    prefix      = var.prefix
  })
}

resource "azurerm_subnet" "application" {
  name                 = "${var.prefix}-${var.environment}-app-subnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.application_subnet]

  # Delegation for future platform workloads can be set later
}

resource "azurerm_subnet" "gateway" {
  name                 = "GatewaySubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.gateway_subnet]

  # VPN Gateway requires this subnet name exactly
}

output "vnet_id" {
  value       = azurerm_virtual_network.this.id
  description = "VNet ID"
}

output "vnet_name" {
  value       = azurerm_virtual_network.this.name
  description = "VNet name"
}

output "application_subnet_id" {
  value       = azurerm_subnet.application.id
  description = "Application subnet ID"
}

output "gateway_subnet_id" {
  value       = azurerm_subnet.gateway.id
  description = "Gateway subnet ID"
}
