terraform {
  required_version = ">= 1.6.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }

# Reads an existing resource; Terraform will not manage or alter it.
data "azurerm_resource_group" "existing" { name = var.resource_group_name }
data "azurerm_client_config" "current" {}

output "existing_resource_group_location" { value = data.azurerm_resource_group.existing.location }
output "current_subscription_id" { value = data.azurerm_client_config.current.subscription_id }
