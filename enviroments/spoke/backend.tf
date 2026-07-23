terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-mgmt"
    storage_account_name = "sttfstateprod001"
    container_name       = "tfstate"
    key                  = "spoke.terraform.tfstate" # Different key prevents overwriting
  }
}