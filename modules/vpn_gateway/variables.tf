variable "prefix" { type = string }
variable "environment" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "gateway_subnet_id" { type = string }
variable "onprem_address_prefixes" { type = list(string) }
variable "shared_key" { type = string }
variable "tags" { type = map(string) }
