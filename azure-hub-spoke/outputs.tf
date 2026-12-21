output "resource_group_name" {
  description = "Name of the lab resource group."
  value       = azurerm_resource_group.lab.name
}

output "hub_vnet_name" {
  description = "Name of the hub VNet."
  value       = azurerm_virtual_network.hub.name
}

output "spoke_vnet_name" {
  description = "Name of the spoke VNet."
  value       = azurerm_virtual_network.spoke.name
}

output "hub_vnet_id" {
  description = "ID of the hub VNet. Mock value in the test, real ID after a real apply."
  value       = azurerm_virtual_network.hub.id
}

output "spoke_vnet_id" {
  description = "ID of the spoke VNet. Mock value in the test, real ID after a real apply."
  value       = azurerm_virtual_network.spoke.id
}

output "spoke_app_subnet_id" {
  description = "ID of the spoke app subnet."
  value       = azurerm_subnet.spoke_app.id
}
