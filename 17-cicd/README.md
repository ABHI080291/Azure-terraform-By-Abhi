# 17 — CI/CD patterns

Both pipeline examples run offline-safe formatting, initialization, validation, and tests for examples that do not create Azure resources. Copy the GitHub Actions workflow into `.github/workflows/` if you want it active.

For an Azure plan/apply pipeline, use OIDC/workload identity federation, a remote backend, least-privilege RBAC, a plan artifact, security/policy scanning, PR review, and a protected approval stage. Never give pull-request code permission to apply production infrastructure.
