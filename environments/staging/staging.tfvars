prefix                  = "acme"
environment             = "staging"
location                = "eastus2"
resource_group_name     = "acme-staging-rg"
application_subnet_cidr = "10.200.2.0/24"
gateway_subnet_cidr     = "10.200.255.0/27"
onprem_address_prefixes = ["192.168.1.0/24"]
shared_key              = "StagingP@ssw0rd123!"

tags = {
  cost_center = "network"
  owner       = "netops"
}
