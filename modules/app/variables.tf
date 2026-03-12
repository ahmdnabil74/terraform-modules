####### start : app service variables ##########


variable "resource_group_name" {
  type = string
  description = "RG name"
}

variable "resource_group_location" {
  type = string
  description = "Location of the resource group for app service"    
}

variable "app_service_plan_name" {
  type = string
  description = "Name of the app service plan"
}

variable "app_service_name" {
  type = string
  description = "Name of the app service"
}

variable "sql_server_name" {
  type = string
  description = "Name of the SQL server"
}

variable "storage_account_name" {
  type = string
  description = "Name of the storage account"
}

variable "sql_database_name" {
  type = string
  description = "Name of the app service"
}

variable "admin_login" {
  type = string
  description = "SQL server administrator login"
}
variable "admin_password" {
  type = string
  description = "SQL server administrator password"
}

####### end : app service variables ##########
