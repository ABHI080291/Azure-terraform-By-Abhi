variable "resource_group_name" { type = string }
variable "location" { type = string, default = "centralindia" }
variable "name_suffix" { type = string }
variable "tags" { type = map(string), default = { environment = "dev", managed_by = "terraform" } }
