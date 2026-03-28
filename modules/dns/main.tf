# DNS module: optional private DNS zone + VNet link
resource "azurerm_private_dns_zone" "privatelink" {
  count = var.enable_private_dns ? 1 : 0

  name                = var.private_dns_zone_name
  resource_group_name = var.resource_group_name

  tags = merge(var.tags, {
    component   = "private-dns"
    environment = var.environment
    prefix      = var.prefix
  })
}

resource "azurerm_private_dns_zone_virtual_network_link" "link" {
  count = var.enable_private_dns ? 1 : 0

  name                  = var.private_dns_link_name
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.privatelink[0].name
  virtual_network_id    = var.vnet_id
  registration_enabled  = true
}

output "private_dns_zone_id" {
  value = (var.enable_private_dns ? azurerm_private_dns_zone.privatelink[0].id : "")
}
