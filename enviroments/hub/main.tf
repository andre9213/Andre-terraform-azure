provider "azurerm" { features {} }

resource "azurerm_resource_group" "rg" {
  name     = "rg-hub-prod"
  location = var.location
}

module "network" {
  source              = "../../modules/network"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vnet_name           = "vnet-hub"
  vnet_address_space  = ["10.0.0.0/16"]
  subnets = {
    "GatewaySubnet"  = { address_prefixes = ["10.0.1.0/24"] }
    "SharedServices" = { address_prefixes = ["10.0.2.0/24"] }
  }
}

module "kv" {
  source              = "../../modules/key_vault"
  kv_name             = "kv-hub-prod-001"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}