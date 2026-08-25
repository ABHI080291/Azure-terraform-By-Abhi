variable "workload" { type = string, default = "platform" }
variable "environment" { type = string, default = "dev" }
variable "location" { type = string, default = "centralindia" }
variable "extra_tags" { type = map(string), default = {} }
