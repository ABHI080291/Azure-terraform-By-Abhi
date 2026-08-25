terraform {
  required_version = ">= 1.6.0"
  required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }
resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  lifecycle {
    prevent_destroy = true # Remove only after deliberate review, or destroy will fail.
  }
}
resource "azurerm_storage_account" "this" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.this.name
  location                 = azurerm_resource_group.this.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
  public_network_access_enabled = false
  lifecycle { create_before_destroy = true }
  depends_on = [azurerm_resource_group.this] # Explicit only for teaching; references already infer this dependency.
}
