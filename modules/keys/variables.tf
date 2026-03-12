

variable "rg_name_key" {
  type = string
  description = "RG name for key vault"
}

variable "rg_location_key" {
  type = string
  description = "RG location for key vault"
}
variable "keyvault_name" {
  type = string
  description = "Name of the key vault"
}
variable "secret_name" {
  type = string
  description = "Name of the secret in key vault"
}   
variable "secret_value" {
  type = string
  description = "Value of the secret in key vault"
  sensitive   = true

}