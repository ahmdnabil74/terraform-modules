

variable "compute_rg_name" {
  type = string
  description = "RG name for cmp"
}

variable "compute_rg_location"{
  type = string
  description = "location of the resource group for cmp"    
}

variable "lnx_vm_name" {
  type = string
  description = "Name of the Linux virtual machine"
}

variable "nw_nic_name" {
  type = string
  description = "Name of the network interface"
}


variable "public_ip_name" {
  type = string
  description = "Name of the public IP address"
}

variable "win_vm_name" {
  type = string
  description = "Name of the Windows virtual machine"
}

variable "vm_subnet" {
  type = string
}

variable "linux_ssh_pub_key_path" {
  type        = string
  description = "Path to the public SSH key for Linux VM"
}

variable "windows_admin_password" {
  type        = string
  description = "Admin password for Windows VM"
  sensitive   = true
}
