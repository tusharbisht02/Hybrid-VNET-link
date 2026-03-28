prefix                  = "acme"
environment             = "prod"
location                = "eastus"
resource_group_name     = "acme-prod-rg"
application_subnet_cidr = "10.200.3.0/24"
gateway_subnet_cidr     = "10.200.255.0/27"
onprem_address_prefixes = ["192.168.1.0/24"]
shared_key              = "ProdP@ssw0rd123!"

tags = {
  cost_center = "network"
  owner       = "netops"
}
