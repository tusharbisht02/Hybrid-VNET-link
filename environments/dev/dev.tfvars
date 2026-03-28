prefix              = "acme"
environment         = "dev"
location            = "eastus2"
resource_group_name = "acme-dev-rg"

# optional overrides
application_subnet_cidr = "10.200.1.0/24"
gateway_subnet_cidr     = "10.200.255.0/27"
onprem_address_prefixes = ["192.168.1.0/24"]
shared_key              = "DevP@ssw0rd123!"

# Tags
tags = {
  cost_center = "network"
  owner       = "netops"
}
