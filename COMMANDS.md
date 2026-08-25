# Terraform Command Reference

Run commands from the directory that contains the root configuration. Prefer a reviewed plan file for applies in team workflows.

## Core workflow

| Command | Purpose |
|---|---|
| `terraform version` | Show Terraform and provider versions. |
| `terraform init` | Initialize providers, modules, and backend. |
| `terraform fmt -recursive` | Format all Terraform files. |
| `terraform fmt -check -recursive` | Fail if formatting is needed (CI-friendly). |
| `terraform validate` | Validate configuration syntax and internal consistency. |
| `terraform plan` | Preview proposed changes. |
| `terraform plan -out=tfplan` | Save an exact reviewed plan. Do not commit it. |
| `terraform apply tfplan` | Apply the saved plan. |
| `terraform apply` | Plan and apply interactively. |
| `terraform destroy` | Remove resources managed by the current state. |

## Input variables and outputs

```bash
terraform plan -var='location=centralindia'
terraform plan -var-file=dev.tfvars
terraform output
terraform output -raw resource_group_name
terraform console
```

Avoid passing secrets through command history. Use a secure CI secret store, managed identity, or a local ignored variable file only where unavoidable.

## State and inspection

```bash
terraform show
terraform show tfplan
terraform state list
terraform state show 'azurerm_resource_group.example'
terraform providers
terraform providers lock -platform=linux_amd64 -platform=darwin_arm64
```

## Targeted and replacement actions

Use these only for recovery or tightly understood exceptions. A normal full plan is safer.

```bash
terraform plan -target='module.network'
terraform apply -target='azurerm_resource_group.example'
terraform plan -replace='azurerm_storage_account.example'
terraform apply -refresh-only
```

## Import and state moves

Prefer declarative `import` and `moved` blocks (see `15-import-move`). Direct state commands do not change Azure resources, but can make future plans surprising.

```bash
terraform import azurerm_resource_group.example \
  '/subscriptions/<subscription-id>/resourceGroups/<resource-group-name>'
terraform state mv azurerm_resource_group.old azurerm_resource_group.new
terraform state rm azurerm_resource_group.example
```

## Workspaces

```bash
terraform workspace list
terraform workspace new dev
terraform workspace select dev
terraform workspace show
terraform workspace delete dev
```

Workspaces separate state but are not a full environment or access-boundary strategy. Use separate backends/subscriptions for production isolation.

## Backend changes and upgrades

```bash
terraform init -reconfigure
terraform init -migrate-state
terraform init -upgrade
terraform get -update
```

Back up or validate remote state migration before changing a shared backend. Use `-upgrade` only after reviewing provider release notes and the resulting plan.

## Debugging

```bash
TF_LOG=INFO terraform plan
TF_LOG=DEBUG TF_LOG_PATH=terraform-debug.log terraform apply
terraform refresh # legacy style: prefer `terraform apply -refresh-only`
```

Never attach debug logs without checking them for sensitive values. Clear debug variables after troubleshooting.

## Azure authentication examples

```bash
az login
az account set --subscription '<subscription-id>'
az account show --output table
```

For automation, use OpenID Connect with Azure and `ARM_USE_OIDC=true`; do not place a client secret in configuration or repository variables.
