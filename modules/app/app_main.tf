/*

| RG: rg-app        |  <-- تطبيقات وخدمات قاعدة البيانات
|------------------|
| - App Service Plan|
| - Web App        |
| - SQL Server     |
| - SQL Database   |
| - Storage Account|
|   - Blob/Container|
+------------------+
           |
*/










resource "azurerm_resource_group" "rg-app" {
  name     = var.resource_group_name
  location = var.resource_group_location
}


resource "azurerm_service_plan" "service_plan" {
    name                = var.app_service_plan_name
    #connect app service plan to resource group
    location            = azurerm_resource_group.rg-app.location 
    resource_group_name = azurerm_resource_group.rg-app.name
    os_type             = "Linux"
    sku_name            = "S1"

}

resource "azurerm_app_service" "service" {
  name                = var.app_service_name
  #create web app
  location            = azurerm_resource_group.rg-app.location #
  resource_group_name = azurerm_resource_group.rg-app.name
  app_service_plan_id = azurerm_service_plan.service_plan.id
  #connect web app to app service plan

  site_config {
    dotnet_framework_version = "v4.0"
    #java_version           = "11"
    #php_version = "5.5"
    scm_type                 = "LocalGit"
    #scm_type                 = "GitHub" #for github connection
    #scm_type                 = "externalgit" #for external git connection
    
    
  }

    app_settings = {
    "Key_app" = "value_app"
  }

    connection_string {
      name  = "Database"
      type  = "SQLServer"
      #type = "PostgreSQL"
      #type = "mysql"
      value = "Server=some-server.mydomain.com;Integrated Security=SSPI"
  }

}

#############################
resource "azurerm_sql_server" "sql_server" {
  name                         = var.sql_server_name
  resource_group_name          = azurerm_resource_group.rg-app.name
  location                     = azurerm_resource_group.rg-app.location
  version                      = "12.0"
  administrator_login          = var.admin_login
  administrator_login_password = var.admin_password

  tags = {
    environment = "production"
  }
}

resource "azurerm_storage_account" "storage_account" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.rg-app.name
  location                 = azurerm_resource_group.rg-app.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_sql_database" "sql_database" {
  name                = var.sql_database_name
  resource_group_name = azurerm_resource_group.rg-app.name
  location            = azurerm_resource_group.rg-app.location
  server_name         = azurerm_sql_server.sql_server.name

  tags = {
    environment = "production"
  }

}

resource "azurerm_mssql_database_extended_auditing_policy" "example" {
  database_id               = azurerm_sql_database.sql_database.id
  storage_endpoint          = azurerm_storage_account.storage_account.primary_blob_endpoint
  storage_account_access_key = azurerm_storage_account.storage_account.primary_access_key
  retention_in_days         = 6
  storage_account_access_key_is_secondary = true
}
#############################


/*
# Connect the security group to the network interface
resource "azurerm_network_interface_security_group_association" "association" {
  network_interface_id      = azurerm_network_interface.nic.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}

# Generate random text for a unique storage account name
resource "random_id" "randomId" {
  keepers = {
    # Generate a new ID only when a new resource group is defined
    resource_group = azurerm_resource_group.rg.name
  }

  byte_length = 8
}

# Create storage account for boot diagnostics
resource "azurerm_storage_account" "storage" {
  name                     = "diag${random_id.randomId.hex}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "production"
  }
}

# Create (and display) an SSH key
resource "tls_private_key" "example_ssh" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Create virtual machine
*/