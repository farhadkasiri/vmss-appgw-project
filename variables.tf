variable "vnet_address_space" {
  default = ["10.0.0.0/16"]
}

variable "appgw_subnet" {
  default = "10.0.1.0/24"
}

variable "vmss_subnet" {
  default = "10.0.2.0/24"
}
