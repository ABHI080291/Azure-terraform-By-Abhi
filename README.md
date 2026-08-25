# Azure Terraform: Basic to Advanced

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6-7B42BC?logo=terraform&logoColor=white)](https://developer.hashicorp.com/terraform)
[![AzureRM](https://img.shields.io/badge/AzureRM-4.x-0078D4?logo=microsoftazure&logoColor=white)](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A practical, progressively structured Azure + Terraform repository for learning, interviews, and day-to-day reference. Examples start small and build toward reusable modules, remote state, testing, CI/CD, security, and advanced deployment patterns.

> **Safety first:** every Azure example requires you to supply your own subscription and unique resource names. Review a plan before applying. Samples never contain credentials or state files.

## Start here

1. Install [Terraform](https://developer.hashicorp.com/terraform/install), the Azure CLI, and an Azure subscription.
2. Authenticate: `az login` then optionally `az account set --subscription "<subscription-id>"`.
3. Enter an example, copy its `terraform.tfvars.example` to `terraform.tfvars`, and replace placeholders.
4. Run `terraform init`, `terraform fmt -recursive`, `terraform validate`, `terraform plan`, then `terraform apply` only after reviewing the plan.
5. Remove lab resources with `terraform destroy` when finished.

## Learning path

| Directory | What it demonstrates |
|---|---|
| `00-prerequisites` | Tooling, Azure authentication, and safe workflow |
| `01-basics`–`03-resource-group` | Provider, blocks, variables, outputs, first Azure resource |
| `04-networking`–`07-dynamic-blocks` | VNets, data sources, `count`, `for_each`, and dynamic nested blocks |
| `08-modules`–`10-workspaces` | Reusable modules, remote state, environments |
| `11-lifecycle-dependencies`–`15-import-move` | Graph control, aliases, expressions, provisioner caveats, refactoring |
| `16-testing-validation`–`18-security` | Checks, tests, CI pipelines, guardrails |
| `19-advanced-patterns` | Composition patterns and production checklist |

## Repository guides

- [Terraform commands](COMMANDS.md) — commands, lifecycle operations, and recovery patterns.
- [Interview questions and answers](INTERVIEW-QA.md) — concise answers from fundamentals to senior-level scenarios.
- [Contributing](CONTRIBUTING.md) — style and safety conventions.

## Useful conventions

- Pin Terraform and provider versions; upgrade intentionally.
- Keep state remote for shared work. Never commit `*.tfstate`, `.terraform/`, secrets, or `terraform.tfvars`.
- Use a resource group per lab, tags, and a unique suffix (`random_string` or a supplied value).
- Prefer managed identities and Key Vault references over plain-text secrets.
- Treat `terraform plan` as a required review artifact; CI should run `fmt`, `validate`, and plan before merge.

## Typical run

```bash
cd 03-resource-group
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
terraform destroy
```

## Cost and cleanup

Most early examples create only a resource group or virtual network, but Azure billing and regional restrictions vary. Inspect plans, use a non-production subscription, set budgets, and destroy labs after use. Examples that only define a backend or demonstrate syntax do not need an apply.

## License

Released under the [MIT License](LICENSE).
