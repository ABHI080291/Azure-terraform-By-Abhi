variable "resource_group_name" {
  type        = string
  description = "Unique resource group name in your subscription."
}
variable "location" { type = string, description = "Azure region, for example centralindia." }
variable "tags" { type = map(string), default = { project = "terraform-learning" } }
