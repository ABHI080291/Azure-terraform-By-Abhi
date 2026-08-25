terraform {
  required_version = ">= 1.6.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }
module "resource_group" {
  source = "../modules/resource-group"
  name = var.resource_group_name
  location = var.location
  tags = var.tags
}
module "vnet" {
  source = "../modules/vnet"
  name = "vnet-${var.name_suffix}"
  location = module.resource_group.location
  resource_group_name = module.resource_group.name
  address_space = ["10.50.0.0/16"]
  subnets = { app = { address_prefixes = ["10.50.1.0/24"] } }
  tags = var.tags
}
output "vnet_id" { value = module.vnet.id }
