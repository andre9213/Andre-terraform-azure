terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-mgmt"
    storage_account_name = "sttfstateprod001" # Must be globally unique
    container_name       = "tfstate"
    key                  = "hub.terraform.tfstate"
  }
}