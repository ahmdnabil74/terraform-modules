output "resource_group_name" {
  description = "The name of the Resource Group"
  value       = azurerm_resource_group.rg-app.name
}

output "resource_group_location" {
  description = "The location of the Resource Group"
  value       = azurerm_resource_group.rg-app.location
}