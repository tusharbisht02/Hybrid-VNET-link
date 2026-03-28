# Security module: NSG and rules for DB traffic
resource "azurerm_network_security_group" "db_nsg" {
  name                = "${var.prefix}-${var.environment}-db-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name

  security_rule {
    name                       = "Allow-SQL-1433"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "1433"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = "VirtualNetwork"
    description                = "Allow SQL server traffic inside VNet"
  }

  security_rule {
    name                       = "Allow-Postgres-5432"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "5432"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = "VirtualNetwork"
    description                = "Allow Postgres traffic inside VNet"
  }

  tags = merge(var.tags, {
    component   = "nsg-db"
    environment = var.environment
    prefix      = var.prefix
  })
}

resource "azurerm_subnet_network_security_group_association" "app_subnet_nsg" {
  subnet_id                 = var.application_subnet_id
  network_security_group_id = azurerm_network_security_group.db_nsg.id
}

output "db_nsg_id" {
  value = azurerm_network_security_group.db_nsg.id
}
