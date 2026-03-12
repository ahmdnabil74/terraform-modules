 /*
 
         |
           v
+------------------+
| RG: rg-compute    |  <-- الأجهزة الافتراضية
|------------------|
| - Linux VM       |
| - Windows VM     |
| - Bastion Host   |
| - NIC + PublicIP |
+------------------+



*/
resource "azurerm_resource_group" "rg_compute" {
  name     = var.compute_rg_name
  location = var.compute_rg_location
}

# NIC for Linux VM
resource "azurerm_network_interface" "linux_nic" {
  name                = var.nw_nic_name
  location            = var.compute_rg_location
  resource_group_name = azurerm_resource_group.rg_compute.name

  ip_configuration {
    name                          = "linux-ipconfig"
    subnet_id                     = var.vm_subnet  # from network module
    private_ip_address_allocation = "Dynamic"
  }
}

# Linux VM
resource "azurerm_linux_virtual_machine" "linux_vm" {
  name                  = var.lnx_vm_name
  location              = var.compute_rg_location
  resource_group_name   = var.compute_rg_name
  network_interface_ids = [azurerm_network_interface.linux_nic.id]
  size                  = "Standard_DS1_v2"

  admin_username = "azureuser"
  admin_ssh_key {
    username   = "azureuser"
    public_key = file(var.linux_ssh_pub_key_path)
  }
 os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }
}

# NIC for Windows VM
resource "azurerm_network_interface" "windows_nic" {
  name                = "windows-nic"
  location            = var.compute_rg_location
  resource_group_name = var.compute_rg_name

  ip_configuration {
    name                          = "windows-ipconfig"
    subnet_id                     = var.vm_subnet  # from network module
    private_ip_address_allocation = "Dynamic"
  }
}

# Windows VM
resource "azurerm_windows_virtual_machine" "windows_vm" {
  name                  = var.win_vm_name
  location              = var.compute_rg_location
  resource_group_name   = var.compute_rg_name
  network_interface_ids = [azurerm_network_interface.windows_nic.id]
  size                  = "Standard_DS1_v2"

  admin_username = "azureuser"
  admin_password = var.windows_admin_password
  
  
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "MicrosoftWindowsDesktop"
    offer     = "Windows-10"
    sku       = "20h2-pro"
    version   = "latest"
  }
}

/*

resource "azurerm_resource_group" "rg-cmp" {
  name     = var.resource_group_name_cmp
  location = var.resource_group_location_cmp
}
resource "azurerm_linux_virtual_machine" "linuxvm" {
  name                  = var.linux_virtual_machine_name
  location              = azurerm_resource_group.rg-cmp.location
  resource_group_name   = azurerm_resource_group.rg-cmp.name
  network_interface_ids = [azurerm_network_interface.nic.id]
  size                  = "Standard_B1s"

  os_disk {
    name                 = "myOsDisk"
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  computer_name                   = "myvm"
  admin_username                  = "azureuser"
  disable_password_authentication = true

  admin_ssh_key {
    username   = "azureuser"
    public_key = tls_private_key.example_ssh.public_key_openssh
  }

  boot_diagnostics {
    storage_account_uri = azurerm_storage_account.storage.primary_blob_endpoint
  }

  tags = {
    environment = "production"
  }
}


resource "azurerm_public_ip" "public_ip" {
  name                = var.public_ip_name
  location            = azurerm_resource_group.rg-cmp.location
  resource_group_name = azurerm_resource_group.rg-cmp.name

  allocation_method   = "Static"
  sku                 = "Standard"
}

# Create Network Security Group and rule

# Create network interface
resource "azurerm_network_interface" "nic" {
  name                = var.network_interface_name
  location            = azurerm_resource_group.rg-cmp.location
  resource_group_name = azurerm_resource_group.rg-cmp.name

  ip_configuration {
    name                          = "myNicConfiguration"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.public_ip.id
  }

  tags = {
    environment = "production"
  }
}


*/