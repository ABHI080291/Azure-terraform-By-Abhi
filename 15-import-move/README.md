# 15 — Import and moved blocks

`import.tf` is intentionally non-runnable until you replace the placeholders. Define configuration first, then import and repeatedly plan until it matches real infrastructure. For refactors, use `moved` blocks instead of deleting/recreating resources; do not use both examples at once without adapting them.
