variable "user_name" { 
  type = string
  description = "User name for Azure AD"
  
}
variable "display_name" {
  type = string
  description = "Display name for Azure AD"
}
variable "mail_nickname" {
  type = string
  description = "Mail nickname for Azure AD"
}
variable "password" {
  type = string
  description = "Password for Azure AD"
}

variable "group_name" {
  type = string
  description = "Name of the group for Azure AD"
}

variable "policy_name" { 
  type = string
  description = "Name of the policy for Azure AD" 
}

variable "policy_definition_id" {
  type = string
  description = "ID of the policy definition for Azure AD"
}

variable "policy_description" {
  type = string
  description = "Description of the policy for Azure AD"
}

variable "policy_display_name" {
  type = string
  description = "Display name of the policy for Azure AD" 
}

variable "enforcement_mode" {
  type = bool
  description = "Enforcement mode for the policy"
}