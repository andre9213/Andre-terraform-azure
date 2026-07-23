output "vnet_id" {
  value       = azurerm_virtual_network.vnet.id
  description = "The unique ID of the created VNet (needed for network peerings)."
}

output "vnet_name" {
  value       = azurerm_virtual_network.vnet.name
  description = "The name of the created VNet."
}

output "subnet_ids" {
  value       = { for k, v in azurerm_subnet.subnet : k => v.id }
  description = "A map linking each subnet name to its internal Azure resource ID."
}