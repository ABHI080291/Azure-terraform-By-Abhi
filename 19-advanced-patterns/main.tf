terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" }
    random  = { source = "hashicorp/random", version = "~> 3.0" }
  }
}
provider "azurerm" { features {} }
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}
locals {
  workload_name = lower("${var.workload}-${var.environment}-${random_string.suffix.result}")
  common_tags = merge({ managed_by = "terraform", environment = var.environment, workload = var.workload }, var.extra_tags)
}
resource "azurerm_resource_group" "this" {
  name = "rg-${local.workload_name}"
  location = var.location
  tags = local.common_tags
}
output "resource_group_name" { value = azurerm_resource_group.this.name }
