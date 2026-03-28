# Root module for enterprise hybrid cloud networking
# It assembles a Network module, a VPN Gateway module, Security, DNS, and optional Container Apps integration.

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = merge(var.tags, {
    environment = var.environment
    prefix      = var.prefix
  })
}

module "network" {
  source              = "./modules/network"
  prefix              = var.prefix
  environment         = var.environment
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vnet_address_space  = var.vnet_address_space
  application_subnet  = var.application_subnet_cidr
  gateway_subnet      = var.gateway_subnet_cidr
  tags                = azurerm_resource_group.main.tags
}

module "vpn_gateway" {
  source = "./modules/vpn_gateway"

  prefix              = var.prefix
  environment         = var.environment
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vnet_name           = module.network.vnet_name
  gateway_subnet_id   = module.network.gateway_subnet_id

  onprem_address_prefixes = var.onprem_address_prefixes
  shared_key              = var.shared_key

  tags = azurerm_resource_group.main.tags
}

module "security" {
  source = "./modules/security"

  prefix                = var.prefix
  environment           = var.environment
  resource_group_name   = azurerm_resource_group.main.name
  location              = azurerm_resource_group.main.location
  vnet_id               = module.network.vnet_id
  application_subnet_id = module.network.application_subnet_id

  tags = azurerm_resource_group.main.tags
}

module "dns" {
  source              = "./modules/dns"
  prefix              = var.prefix
  environment         = var.environment
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vnet_id             = module.network.vnet_id

  enable_private_dns    = var.enable_private_dns
  private_dns_zone_name = var.private_dns_zone_name
  private_dns_link_name = "${var.prefix}-${var.environment}-privatelink"

  tags = azurerm_resource_group.main.tags
}

module "containerapps" {
  source                = "./modules/containerapps"
  count                 = var.enable_containerapps ? 1 : 0
  prefix                = var.prefix
  environment           = var.environment
  resource_group_name   = azurerm_resource_group.main.name
  location              = azurerm_resource_group.main.location
  vnet_id               = module.network.vnet_id
  application_subnet_id = module.network.application_subnet_id

  tags = azurerm_resource_group.main.tags
}
