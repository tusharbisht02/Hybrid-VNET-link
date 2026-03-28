variable "prefix" {
  type        = string
  description = "Naming prefix for resource names"
  default     = "acme"
}

variable "environment" {
  type        = string
  description = "Deployment environment (dev/staging/prod)"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "eastus"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Virtual network address space"
  default     = ["10.200.0.0/16"]
}

variable "application_subnet_cidr" {
  type        = string
  description = "Application subnet CIDR"
  default     = "10.200.1.0/24"
}

variable "gateway_subnet_cidr" {
  type        = string
  description = "Gateway subnet CIDR"
  default     = "10.200.255.0/27"
}

variable "onprem_address_prefixes" {
  type        = list(string)
  description = "On-premise network prefixes for Local Network Gateway"
  default     = ["192.168.1.0/24"]
}

variable "shared_key" {
  type        = string
  description = "Site-to-site VPN shared key"
  sensitive   = true
  default     = "ChangeMe123!"
}

variable "tags" {
  type = map(string)
  default = {
    cost_center = "network"
    owner       = "netops"
  }
}

variable "enable_private_dns" {
  type        = bool
  description = "Enable private DNS zone for private endpoints"
  default     = true
}

variable "private_dns_zone_name" {
  type        = string
  description = "Private DNS zone name"
  default     = "privatelink.local"
}

variable "enable_containerapps" {
  type        = bool
  description = "Optional deployment of Container Apps environment"
  default     = false
}
