terraform {
  required_version = ">= 1.6.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }

resource "azurerm_resource_group" "this" {
  for_each = var.resource_groups
  name     = each.value.name
  location = each.value.location
  tags     = merge(var.common_tags, each.value.tags)
}

# `count` is appropriate for an ordered, homogeneous list, but index changes can recreate resources.
resource "azurerm_resource_group" "sandbox" {
  count    = var.create_sandboxes ? var.sandbox_count : 0
  name     = "rg-sandbox-${count.index + 1}-${var.name_suffix}"
  location = var.default_location
  tags     = var.common_tags
}

output "resource_group_ids" { value = { for key, rg in azurerm_resource_group.this : key => rg.id } }
