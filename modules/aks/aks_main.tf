
/*
+------------------+
| RG: rg-containers |  <-- الحاويات و AKS
|------------------|
| - AKS Cluster    |
| - ACR            |
+------------------+
           |
           v


*/
/*


resource "azurerm_resource_group" "rg-aks" {
  name     = var.resource_group_name_aks
  location = var.resource_group_location_aks
}


resource "azurerm_role_assignment" "role_acrpull" {
  scope                            = azurerm_container_registry.acr.id
  role_definition_name             = "AcrPull"
  principal_id                     = azurerm_kubernetes_cluster.akc.kubelet_identity.0.object_id
  skip_service_principal_aad_check = true
}

resource "azurerm_container_registry" "acr" {
  name                = var.container_registry_name
  resource_group_name = azurerm_resource_group.rg-aks.name
  location            =azurerm_resource_group.rg-aks.location
  sku                 = "Basic"
  admin_enabled       = false
}


############################################# sec 5 - 07
resource "azurerm_kubernetes_cluster" "akc" {
  name                = var.kubernetes_cluster_name
  kubernetes_version  = var.kubernetes_version
  location            = azurerm_resource_group.rg-aks.location
  resource_group_name = azurerm_resource_group.rg-aks.name
  dns_prefix          = var.kubernetes_cluster_name

  #create dnp could be seperate from cluster resource but for 
  #simplicity we will create it in the same resource
    default_node_pool {
    name                = "system"
    node_count          = var.system_node_pool_count
    vm_size             = "Standard_B2s"
    type                = "VirtualMachineScaleSets"
    zones  = [1, 2, 3]
  }
  #Managed Identity is best than service principal for authentication
  # to other Azure services. It is more secure and easier to manage.
    identity {
      type = "SystemAssigned"
    }

  #we will use kubenet network plugin for simplicity
  # but azure (CNI) is better for production workloads 
  #as it provides better network performance 
  #and more features like network policies and Azure VNET integration.
    network_profile {
      load_balancer_sku = "standard"
      network_plugin    = "kubenet" # azure (CNI)
    }
 
}

*/