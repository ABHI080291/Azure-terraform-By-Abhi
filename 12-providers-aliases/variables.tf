variable "primary_resource_group_name" { type = string }
variable "primary_location" { type = string, default = "centralindia" }
variable "secondary_subscription_id" { type = string, sensitive = true, description = "Second subscription ID; never commit it." }
variable "secondary_resource_group_name" { type = string }
variable "secondary_location" { type = string, default = "eastus" }
