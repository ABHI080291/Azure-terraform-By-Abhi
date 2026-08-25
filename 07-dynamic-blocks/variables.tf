variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "name_suffix" { type = string }
variable "security_rules" {
  description = "Only allow required traffic; do not use 0.0.0.0/0 for administration."
  type = map(object({ priority = number, direction = string, access = string, protocol = string, destination_port = string, source_address_prefix = string }))
  default = {}
}
