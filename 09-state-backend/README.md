# 09 — Remote state with Azure Storage

Create the backend storage separately (often through a bootstrap configuration), then copy `backend.tf.example` to `backend.tf` and replace placeholders. The backend container should be private, encrypted, protected by RBAC, versioning/soft delete where available, and isolated from application resources.

```bash
terraform init -migrate-state
```

Do not put backend access keys in source code. Use Azure AD authentication (`use_azuread_auth = true`) and an identity with the necessary Blob Data role. Backend blocks cannot use normal variables, so use partial configuration or CI-supplied backend settings when needed.
