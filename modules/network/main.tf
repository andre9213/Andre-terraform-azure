# Create the main Virtual Network
resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_address_space
}

# Dynamically create multiple subnets using a loop (for_each)
resource "azurerm_subnet" "subnet" {
  for_each             = var.subnets
  name                 = each.key # Takes the map key as the subnet name (e.g., "GatewaySubnet")
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = each.value.address_prefixes # Takes the CIDR range
}