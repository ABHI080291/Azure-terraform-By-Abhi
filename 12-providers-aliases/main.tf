terraform {
  required_version = ">= 1.6.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }
provider "azurerm" {
  alias           = "secondary"
  subscription_id = var.secondary_subscription_id # Placeholder; use only when you need a second target.
  features {}
}
resource "azurerm_resource_group" "primary" {
  name     = var.primary_resource_group_name
  location = var.primary_location
}
resource "azurerm_resource_group" "secondary" {
  provider = azurerm.secondary
  name     = var.secondary_resource_group_name
  location = var.secondary_location
}
