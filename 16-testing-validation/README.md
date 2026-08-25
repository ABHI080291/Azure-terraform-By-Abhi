# 16 — Validation and tests

Run `terraform test` after `terraform init`. Input validation fails early, `check` blocks report operational assertions, and `.tftest.hcl` files test expected behavior. Add provider/resource tests with isolated credentials and temporary infrastructure only when necessary.
