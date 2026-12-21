mock_provider "azurerm" {}

variables {
  subscription_id = "00000000-0000-0000-0000-000000000000"
}

run "hub_spoke_plan" {
  command = plan

  assert {
    condition     = contains(azurerm_virtual_network.hub.address_space, "10.10.0.0/16")
    error_message = "Hub VNet should use 10.10.0.0/16."
  }

  assert {
    condition     = contains(azurerm_virtual_network.spoke.address_space, "10.20.0.0/16")
    error_message = "Spoke VNet should use 10.20.0.0/16."
  }

  assert {
    condition     = contains(azurerm_subnet.spoke_app.address_prefixes, "10.20.1.0/24")
    error_message = "Spoke app subnet should use 10.20.1.0/24."
  }

  assert {
    condition     = azurerm_virtual_network_peering.hub_to_spoke.allow_virtual_network_access == true
    error_message = "Hub to spoke peering should allow virtual network access."
  }

  assert {
    condition     = azurerm_virtual_network_peering.spoke_to_hub.allow_virtual_network_access == true
    error_message = "Spoke to hub peering should allow virtual network access."
  }
}

run "hub_spoke_mock_apply" {
  command = apply

  assert {
    condition     = output.hub_vnet_name == "lab-hub-vnet"
    error_message = "Hub VNet name should be lab-hub-vnet."
  }

  assert {
    condition     = output.spoke_vnet_name == "lab-spoke-vnet"
    error_message = "Spoke VNet name should be lab-spoke-vnet."
  }

  assert {
    condition     = output.resource_group_name == "lab-rg"
    error_message = "Resource group name should be lab-rg."
  }
}
