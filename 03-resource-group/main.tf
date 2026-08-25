terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" }
  }
}

provider "azurerm" { features {} }

resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = merge(var.tags, { managed_by = "terraform" })
}

output "resource_group_id" { value = azurerm_resource_group.this.id }
output "resource_group_name" { value = azurerm_resource_group.this.name }
