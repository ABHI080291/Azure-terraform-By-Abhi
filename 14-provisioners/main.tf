terraform {
  required_version = ">= 1.6.0"
  required_providers { null = { source = "hashicorp/null", version = "~> 3.0" } }
}
# Demonstration only. Provisioners are a last resort: they are imperative and difficult to retry/idempotently manage.
resource "null_resource" "warning" {
  triggers = { message = "Prefer cloud-init, VM extensions, managed identities, or configuration management." }
  provisioner "local-exec" { command = "echo '${self.triggers.message}'" }
}
