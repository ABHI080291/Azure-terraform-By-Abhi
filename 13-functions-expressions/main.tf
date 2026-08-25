variable "environment" { type = string, default = "dev" }
variable "locations" { type = list(string), default = ["centralindia", "eastus"] }
variable "extra_tags" { type = map(string), default = {} }
locals {
  normalized_env = lower(trimspace(var.environment))
  name           = "rg-${local.normalized_env}-${substr(md5(join("-", var.locations)), 0, 6)}"
  tags = merge({ environment = local.normalized_env, managed_by = "terraform" }, var.extra_tags)
  selected_location = try(var.locations[0], "centralindia")
}
output "computed_values" { value = { name = local.name, tags = local.tags, location = local.selected_location } }
