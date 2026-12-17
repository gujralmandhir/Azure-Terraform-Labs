terraform {
  backend "azurerm" {
    resource_group_name  = "rg-blbstorage"
    storage_account_name = "blbtfstorage1982"
    container_name       = "blbtfcontainer"
    key                  = "bootstrap.terraform.tfstate"
  }
}