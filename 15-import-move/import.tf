# Terraform 1.5+ declarative import. First create matching resource configuration,
# replace placeholders, then run plan/apply. Remove after the import is complete.
import {
  to = azurerm_resource_group.example
  id = "/subscriptions/<subscription-id>/resourceGroups/<resource-group-name>"
}
