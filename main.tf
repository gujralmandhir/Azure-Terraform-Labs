terraform {
  required_version = ">= 1.0.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

resource "azurerm_resource_group" "blbstorage" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "tfstorage" {
  name                            = var.storage_account_name
  resource_group_name             = azurerm_resource_group.blbstorage.name
  location                        = azurerm_resource_group.blbstorage.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false

  blob_properties {
    versioning_enabled = true
  }
}

resource "azurerm_storage_container" "tfcontainer" {
  name                  = "blbtfcontainer"
  storage_account_id    = azurerm_storage_account.tfstorage.id
  container_access_type = "private"
}
