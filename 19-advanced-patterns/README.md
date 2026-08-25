# 19 — Advanced patterns

This sample composes a generated suffix, normalized tags, and a resource group. Use it as a small root-module pattern, not a one-size-fits-all framework.

## Production design patterns

- **Layering:** separate bootstrap/state, shared network, identity, and workload stacks; use data sources or carefully controlled remote-state outputs between layers.
- **Environment isolation:** use distinct subscriptions/backends/identities for production; keep provider and module versions pinned.
- **Module contracts:** stable, typed variables; outputs only for needed integration points; semantic version releases; examples and tests.
- **Policy as code:** enforce allowed regions/SKUs, mandatory tags, encryption, diagnostic settings, and no public exposure with Azure Policy or a policy engine.
- **Delivery:** PR plan → policy/security scan → approved immutable plan → protected apply. Re-plan if the plan is stale.
- **Observability and cost:** standard tags, budgets, activity logs, diagnostic settings, alerts, and periodic drift plans.

## Before production

Review service limits and region availability, recovery/RPO needs, network/DNS design, least-privilege RBAC, state recovery, dependency order, resource locks, destructive-change controls, rollback approach, and ownership/runbooks.
