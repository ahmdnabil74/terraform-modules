


/*
-user
-group
-policy assignment
-policy 2
- storage account
*/
resource "azuread_user" "user" {
  user_principal_name = var.display_name
  display_name        = var.display_name
  mail_nickname       = var.mail_nickname
  password            = var.password
}
 

resource "azuread_group" "group" {
  display_name = var.group_name
  members = [
    azuread_user.user.object_id
  ]
}

data "azurerm_subscription" "subscription" {
}

resource "azurerm_policy_assignment" "policy" {
  name                 = var.policy_name
  scope                = data.azurerm_subscription.subscription.id
  policy_definition_id = var.policy_definition_id
  description          = var.policy_description
  display_name         = var.policy_display_name
  enforcement_mode     = var.enforcement_mode

  parameters = <<PARAMETERS
{
  "listOfAllowedLocations": {
    "value": [ "West Europe" ]
  }
}
PARAMETERS
}


