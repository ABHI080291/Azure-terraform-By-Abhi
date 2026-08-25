# Contributing

Keep examples small, focused, and safe to run. Use `terraform fmt`, pin versions, declare variables with descriptions and types, and include outputs only when useful.

Before opening a pull request:

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Do not commit state, plans, access keys, client secrets, private endpoints, tenant/subscription IDs, or local `terraform.tfvars` files. Every resource that can incur cost should have an obvious `terraform destroy` path and appropriate tags.
