terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# A Terraform configuration has blocks, arguments, expressions, and resource addresses.
# This output runs without creating Azure resources.
output "hello" {
  value       = "Terraform configuration initialized successfully."
  description = "A first output."
}
