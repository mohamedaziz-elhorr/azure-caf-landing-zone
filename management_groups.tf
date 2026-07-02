resource "azurerm_management_group" "platform" {
  display_name       = "Platform"
  parent_management_group_id = data.azurerm_management_group.root.id
}

resource "azurerm_management_group" "platform_connectivity" {
  display_name       = "Platform / Connectivity"
  parent_management_group_id = azurerm_management_group.platform.id
}

resource "azurerm_management_group" "platform_identity" {
  display_name       = "Platform / Identity"
  parent_management_group_id = azurerm_management_group.platform.id
}

resource "azurerm_management_group" "landing_zones" {
  display_name       = "Landing Zones"
  parent_management_group_id = data.azurerm_management_group.root.id
}

resource "azurerm_management_group" "landing_zones_corp" {
  display_name       = "Landing Zones / Corp"
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

resource "azurerm_management_group" "landing_zones_online" {
  display_name       = "Landing Zones / Online"
  parent_management_group_id = azurerm_management_group.landing_zones.id
}
