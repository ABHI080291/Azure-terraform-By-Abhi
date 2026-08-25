# 18 — Security baseline

This storage account example disables public network access and shared keys, requires TLS, and prevents public nested items. Those defaults require private connectivity and Azure RBAC/data-plane permissions before applications can use the account.

Security checklist: use OIDC identities; scope RBAC narrowly; secure and lock remote state; use Key Vault/managed identity; scan with tools such as `tfsec`, `checkov`, or platform policy; enforce tags, budgets, and diagnostic settings; and review plans for data exposure or destructive replacements.
