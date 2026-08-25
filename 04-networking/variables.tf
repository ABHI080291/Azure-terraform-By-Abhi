variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "name_suffix" { type = string, description = "Lowercase, organization-unique suffix." }
variable "vnet_cidr" { type = string, default = "10.40.0.0/16" }
variable "subnet_cidr" { type = string, default = "10.40.1.0/24" }
variable "tags" { type = map(string), default = { managed_by = "terraform", project = "learning" } }
