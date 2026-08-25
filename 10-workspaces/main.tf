terraform {
  required_version = ">= 1.6.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }
locals {
  environment = terraform.workspace
  location_by_workspace = { default = "centralindia", dev = "centralindia", test = "eastus" }
  location = lookup(local.location_by_workspace, local.environment, "centralindia")
}
resource "azurerm_resource_group" "this" {
  name = "rg-tf-workspace-${local.environment}-${var.name_suffix}"
  location = local.location
  tags = { environment = local.environment, managed_by = "terraform" }
}
