terraform {
  required_version = ">= 1.6.0"
}

variable "environment" {
  description = "Short environment name."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "environment must be dev, test, or prod."
  }
}

variable "owners" {
  description = "People or team responsible for the lab."
  type        = set(string)
  default     = ["platform-team"]
}

locals {
  common_tags = {
    environment = var.environment
    managed_by  = "terraform"
    owners      = join(",", sort(tolist(var.owners)))
  }
}

output "common_tags" {
  value       = local.common_tags
  description = "Reusable computed tags."
}
