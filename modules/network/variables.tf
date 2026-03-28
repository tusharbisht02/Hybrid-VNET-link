variable "prefix" {
  type = string
}

variable "environment" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "application_subnet" {
  type = string
}

variable "gateway_subnet" {
  type = string
}

variable "tags" {
  type = map(string)
}
