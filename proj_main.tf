
/*
module "app" {
  source = ".\\modules\\app"
  resource_group_name         = var.resource_group_name_app_root
  resource_group_location     = var.resource_group_location_app_root
  app_service_plan_name       = var.app_service_plan_root
  app_service_name            = var.app_service_root
  sql_server_name             = var.sql_server_root
  storage_account_name        = var.storage_account_root
  sql_database_name           = var.sql_database_root
  admin_login                 = var.admin_login_root
  admin_password              = var.admin_password_root
}


module "aks" {
  source = ".\\modules\\aks"
  resource_group_name_aks         = var.resource_group_name_aks_root
  resource_group_location_aks     = var.resource_group_location_aks_root
  kubernetes_cluster_name       = var.kubernetes_cluster_name_root
  kubernetes_version            = var.kubernetes_version_root
  system_node_pool_count             = var.system_node_pool_count_root
  container_registry_name        = var.container_registry_name_root
}
*/

/*


module "compute" {
  source = ".\\modules\\compute"
  resource_group_name_cmp         = var.resource_group_name_cmp_root
  resource_group_location_cmp     = var.resource_group_location_cmp_root
  linux_virtual_machine_name      = var.linux_virtual_machine_name_root
  network_interface_name          = var.network_interface_name_root
  public_ip_name                  = var.public_ip_name_root
}
*/

module "network" {
  source = ".\\modules\\network"
  
  resource_group_name_nw          = var.resource_group_name_nw_root
  resource_group_location_nw      = var.resource_group_location_nw_root
  vnet                            = var.vnet_root
  vm_subnet                       = var.vm_subnet_root
  bas_subnet                      = var.bas_subnet_root
  bas_ip                          = var.bas_ip_root
  bas_host                        = var.bas_host_root
}

module "compute" {
  source = ".\\modules\\compute"
  vm_subnet = module.network.vm_subnet_id

  compute_rg_name               = var.resource_group_name_cmp_root
  compute_rg_location           = var.resource_group_location_cmp_root      
  lnx_vm_name                   = var.lnx_vm_name_root
  nw_nic_name                   = var.nw_nic_name_root
  public_ip_name                = var.public_ip_name_root
  win_vm_name                   = var.win_vm_name_root
  linux_ssh_pub_key_path        = var.linux_ssh_pub_key_path_root
  windows_admin_password        = var.windows_admin_password_root
  depends_on = [
    module.network
  ]
}
/*
module "keys" {
  source = ".\\modules\\keys"

  #rg_name_key             = var.rg_namekey_root
  rg_location_key         = var.rg_location_key_root
  keyvault_name           = var.keyvault_name_root
  secret_name             = var.secret_name_root
  secret_value            = var.secret_value_root
  
}
*/