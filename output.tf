





/*
output "web_app_url" {
  description = "The default hostname of the Web App"
  value       = azurerm_app_service.rg.default_site_hostname
}
*/
/*
output "web_app_outbound_ips" {
  description = "The outbound IP addresses of the Web App"
  value       = azurerm_app_service.rg.outbound_ip_addresses
}
*/
##############################################
/*
################################################\

output "client_certificate" {
  value = azurerm_kubernetes_cluster.akc.kube_config.0.client_certificate
  sensitive = true
}

output "kube_config" {
  value = azurerm_kubernetes_cluster.akc.kube_config_raw
  sensitive = true
}

*/