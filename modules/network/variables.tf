

variable "resource_group_name_nw" {
  type = string
  description = "RG name for nw"
}

variable "resource_group_location_nw"{
  type = string
  description = "location of the resource group for nw"    
}
variable "vnet"{
  type = string
  description = "location of the resource group for nw"    
}
variable "vm_subnet" {
  type = string
  description = "Name of the virtual network"
}
variable "bas_subnet" {
  type = string
  description = "Name of the virtual network"
}
variable "bas_ip"{
  description = "Name of the virtual network"
}
variable "bas_host" {
  type = string
  description = "Name of the virtual network"
}

