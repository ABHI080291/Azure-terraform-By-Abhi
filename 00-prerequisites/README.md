# Prerequisites and safe workflow

Install Terraform 1.6+ and Azure CLI, then sign in with `az login`. Confirm the selected subscription with `az account show`. The AzureRM provider uses the Azure CLI session locally; production automation should use OIDC.

Use an isolated non-production subscription, a dedicated resource group, least-privilege RBAC, and a budget. Always run `terraform plan` before `apply` and `terraform destroy` after disposable labs.

```bash
terraform -version
az version
az login
az account show --output table
```
