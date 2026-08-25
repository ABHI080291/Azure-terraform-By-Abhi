# 11 — Lifecycle and dependencies

Lifecycle rules alter Terraform’s default behavior and can create surprises. `prevent_destroy` protects the resource group here, so remove it temporarily only when you intentionally want to clean up. `depends_on` is rarely needed when a direct reference already exists.
