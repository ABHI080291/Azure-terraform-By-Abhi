variable "name_suffix" { type = string }
variable "default_location" { type = string, default = "centralindia" }
variable "create_sandboxes" { type = bool, default = false }
variable "sandbox_count" { type = number, default = 2 }
variable "common_tags" { type = map(string), default = { managed_by = "terraform" } }
variable "resource_groups" {
  type = map(object({ name = string, location = string, tags = optional(map(string), {}) }))
  default = {}
}
