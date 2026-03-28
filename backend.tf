terraform {
  backend "azurerm" {
    resource_group_name  = "<state-rg>"
    storage_account_name = "<state-storage-account>"
    container_name       = "tfstate"
    key                  = "hybrid-vnet-link.tfstate"
  }
}
