# Azure Terraform labs

Personal practice repo for Terraform on Azure. Everything here is a lab, not production.

## What this folder does

Creates the storage that holds Terraform state for the other labs:

- Resource group `rg-blbstorage` (East US)
- Storage account (Standard LRS, TLS 1.2 minimum, public blob access off, blob versioning on)
- Private container for state files

After the first apply, the local state was moved into this storage account using the `azurerm` backend.

## Files

| File | Purpose |
|---|---|
| `main.tf` | Provider, resource group, storage account, container |
| `variables.tf` | Input variable declarations |
| `backend.tf` | Remote state location (storage account, container, key) |
| `.terraform.lock.hcl` | Pinned provider version |
| `terraform.tfvars` | Variable values. Not committed. |

## How to run

1. Sign in: `az login`
2. Create `terraform.tfvars` with your own values:
   ```hcl
   subscription_id      = "<subscription-id>"
   resource_group_name  = "rg-blbstorage"
   location             = "East US"
   storage_account_name = "<globally-unique-name>"
   ```
3. First time on a new subscription, the backend storage does not exist yet. Move `backend.tf` aside, then run `terraform init`, `plan`, `apply`. After that, restore `backend.tf` and run `terraform init -migrate-state`.
4. Later runs: `terraform init`, `terraform plan -out tfplan`, `terraform apply tfplan`

## Notes

- State lives in blob storage (key `bootstrap.terraform.tfstate`). Other labs use the same container with their own key.
- Do not destroy this config while other labs still use its storage.
- No secrets are stored in this repo. `*.tfstate`, `*.tfvars` and `.terraform/` are in `.gitignore`.
- The first apply ran in Cloud Shell and the session ended, which lost the local state. The resource group was recovered with `terraform import`.

