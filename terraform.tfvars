


####### start : account variables ##########
  user_name_root           = "ahmed@ahmeddnabil200200gmail.onmicrosoft.com"
  display_name_root        = "Ahmed Nabil"
  mail_nickname_root       = "Ahmed"
  password_root            = "sser@sswd99!"
  group_name_root          = "my-tf-group"
/*
  storage_account_name   = "storageacc017"
  storage_container_name = "my-files"
  storage_blob_name "sample-file.sh"
  */
####### end : account variables ##########

/*
####### start : aks variable ##########
resource_group_name_aks_root     = "resource-group-aks"
resource_group_location_aks_root = "indonesiacentral"
kubernetes_cluster_name_root     = "k8s-cluster-name"
kubernetes_version_root          = "1.33.0"
system_node_pool_count_root      = 3
container_registry_name_root     = "contreg98732"
####### end :  aks variable ##########
*/


####### start : app service variables ##########
/*
resource_group_name_app_root      = "resource-group-app"
resource_group_location_app_root  = "southeastasia"
app_service_plan_root             = "app-service-plan"   
app_service_root                  = "terraform-demo"
sql_server_root                   = "tf-sql-server1"
storage_account_root              = "tfstaccount96514"
sql_database_root                 = "tf-sql-database1"
admin_login_root                  = "user01"
admin_password_root               = "@Aa123456789!"
####### end : app service variables ##########
*/



####### start : compute variables ##########
resource_group_name_cmp_root      = "resource-group-compute"
resource_group_location_cmp_root  = "eastus"
lnx_vm_name_root                  = "linux-virtual-machine"
nw_nic_name_root                  = "network-interface"
public_ip_name_root               = "public-ip"
win_vm_name_root                  = "windows-virtual-machine"
linux_ssh_pub_key_path_root       = "~/.ssh/id_rsa.pub"
windows_admin_password_root       = "Aa1234567890!"
####### end : compute variables ##########



####### start :  network variables ##########
resource_group_name_nw_root      = "resource-group-network"
resource_group_location_nw_root  = "eastus" 
vnet_root                        = "virtual-network"
vm_subnet_root                   = "vm-subnet"
bas_subnet_root                  = "AzureBastionSubnet"
bas_ip_root                      = "bas-subnet"       
bas_host_root                    = "bas-root-host"
/*
fw_name_root                      = "firewall-name"
fw_public_ip_name_root            = "firewall-public-ip"
fw_subnet_name_root              = "AzureFirewallSubnet"
fw_subnet_ip_root                = "fw-subnet-ip"
fw_rules_collection_name_root      = "fw-rules-collection"
*/
####### end :  network variables ##########


####### start : keys and policies variables ##########
#rg_namekey_root       = "rgkvvv123"
rg_location_key_root  = "westeurope"
keyvault_name_root    = "ahmadtfkv01"
secret_name_root      = "DatabaseeePassword"
secret_value_root     = "@Aa12345006789!"
 policy_name_root           = "deny-not-allowed-locations"
  policy_definition_id_root    = "/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c"
  policy_description_root    = "Policy Assignment for allowed Azure locations"  
  policy_display_name_root   = "Allowed Locations Policy Assignment"
  enforcement_mode_root          = true
####### end : keys variables ##########



/*
####### start :  security variables ##########
resource_group_name_security     = "resource-group-security"
resource_group_location_security  = "northeurope"
####### end :  security variables ##########




*/





