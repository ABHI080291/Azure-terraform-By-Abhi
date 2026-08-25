terraform {
  required_version = ">= 1.6.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }
resource "azurerm_resource_group" "example" {
  name = var.resource_group_name
  location = var.location
}
# Keep this mapping when renaming an address, then remove only after all relevant states have applied it.
# moved { from = azurerm_resource_group.old_name to = azurerm_resource_group.example }
