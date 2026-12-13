variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "environment" {
  type = string
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.10.0.0/16"]
}

variable "snet_app_prefix" {
  type    = list(string)
  default = ["10.10.1.0/24"]
}

variable "snet_pe_prefix" {
  type    = list(string)
  default = ["10.10.2.0/24"]
}
