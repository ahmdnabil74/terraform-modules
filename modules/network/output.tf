# Outputs to be used by compute module
output "vm_subnet_id" {
  value = azurerm_subnet.vm_subnet.id
}

output "bastion_host_id" {
  value = azurerm_bastion_host.bastion.id
}
