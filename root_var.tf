####### start : app service variables ##########

/*
variable "resource_group_name_app_root" {
  type = string
  description = "RG name"
}

variable "resource_group_location_app_root" {
  type = string
  description = "Location of the resource group for app service"    
}

variable "app_service_plan_root" {
  type = string
  description = "Name of the app service plan"
}

variable "app_service_root" {
  type = string
  description = "Name of the app service"
}

variable "sql_server_root" {
  type = string
  description = "Name of the SQL server"
}

variable "storage_account_root" {
  type = string
  description = "Name of the storage account"
}

variable "sql_database_root" {
  type = string
  description = "Name of the app service"
}

variable "admin_login_root" {
  type = string
  description = "SQL server administrator login"
}
variable "admin_password_root" {
  type = string
  description = "SQL server administrator password"
}

####### end : app service variables ##########

############# start : aks ###############
variable "resource_group_name_aks_root" {
  type = string
  description = "RG name for aks"
}

variable "resource_group_location_aks_root"{
  type = string
  description = "location of the resource group for aks"    
}

variable "kubernetes_cluster_name_root" {
  type = string
  description = "Name of the Kubernetes cluster"
}
variable "kubernetes_version_root" {
  type = string
  description = "Version of the Kubernetes cluster"
}
variable "system_node_pool_count_root" {
  type = string
  description = "Count of nodes in the system node pool"
}

variable "container_registry_name_root" {
  type = string
  description = "Name of the container registry"
}
####### end : aks ##########
*/



####################start : compute ####################
variable "resource_group_name_cmp_root" {
  type = string
  description = "RG name for cmp"
}

variable "resource_group_location_cmp_root"{
  type = string
  description = "location of the resource group for aks"    
}

variable "lnx_vm_name_root" {
  type = string
  description = "Name of the Linux virtual machine"
}

variable "nw_nic_name_root" {
  type = string
  description = "Name of the network interface"
}
variable "public_ip_name_root" {
  type = string
  description = "Name of the public IP address"
}

variable "win_vm_name_root" {
  type = string
  description = "Name of the Windows virtual machine"
}

####################end : compute ####################

####################start : nw ####################

variable "resource_group_name_nw_root" {
  type = string
  description = "RG name for nw"
}

variable "resource_group_location_nw_root"{
  type = string
  description = "location of the resource group for nw"    
}
variable "vnet_root"{
  type = string
  description = "location of the resource group for nw"    
}
variable "vm_subnet_root" {
  type = string
  description = "Name of the virtual network"
}
variable "bas_subnet_root" {
  type = string
  description = "Name of the virtual network"
}
variable "bas_ip_root" {
  type = string
  description = "Name of the virtual network"
}
variable "bas_host_root" {
  type = string
  description = "Name of the virtual network"
}
variable "linux_ssh_pub_key_path_root" {
  type        = string
  description = "Path to the public SSH key for Linux VM"
}

variable "windows_admin_password_root" {
  type        = string
  description = "Admin password for Windows VM"
  sensitive   = true
}
####################end : nw ####################

####################start : account ####################
variable "user_name_root" { 
  type = string
  description = "User name for Azure AD"
  
}
variable "display_name_root" {
  type = string
  description = "Display name for Azure AD"
}
variable "mail_nickname_root" {
  type = string
  description = "Mail nickname for Azure AD"
}
variable "password_root" {
  type = string
  description = "Password for Azure AD"
}

variable "group_name_root" {
  type = string
  description = "Name of the group for Azure AD"
}
variable "policy_name_root" { 
  type = string
  description = "Name of the policy for Azure AD" 
}

variable "policy_definition_id_root" {
  type = string
  description = "ID of the policy definition for Azure AD"
}

variable "policy_description_root" {
  type = string
  description = "Description of the policy for Azure AD"
}

variable "policy_display_name_root" {
  type = string
  description = "Display name of the policy for Azure AD" 
}

variable "enforcement_mode_root" {
  type = bool
  description = "Enforcement mode for the policy"
}
####################end : account ####################

####################start : keys ####################

variable "rg_namekey_root " {
  type = string
  description = "RG name for key vault"
}

variable "rg_location_key_root" {
  type = string
  description = "RG location for key vault"
}
variable "keyvault_name_root" {
  type = string
  description = "Name of the key vault"
}
variable "secret_name_root" {
  type = string
  description = "Name of the secret in key vault"
}   
variable "secret_value_root" {
  type = string
  description = "Value of the secret in key vault"
  sensitive   = true
}


####################end : account ####################

/*
variable "subnet_name_root" {
  type = string
  description = "Name of the subnet"
}
variable "nsg_root" {
  type = string
  description = "Name of the network security group"
}
*/

