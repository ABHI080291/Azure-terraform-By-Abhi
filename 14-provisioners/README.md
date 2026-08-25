# 14 — Provisioners (caveat)

Provisioners are not a general deployment tool. Terraform cannot fully model what arbitrary commands change. Prefer Azure VM extensions, cloud-init, custom images, Azure Automation, or Ansible. This sample has no Azure resources and only prints a warning.
