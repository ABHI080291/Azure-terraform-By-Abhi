terraform { required_version = ">= 1.6.0" }
variable "environment" {
  type = string
  validation {
    condition = contains(["dev", "test", "prod"], var.environment)
    error_message = "Use dev, test, or prod."
  }
}
locals { name = "rg-${var.environment}-example" }
check "naming_convention" {
  assert {
    condition = can(regex("^rg-[a-z0-9-]+$", local.name))
    error_message = "Resource group names must use the rg- prefix and lowercase letters, digits, hyphens."
  }
}
output "name" { value = local.name }
