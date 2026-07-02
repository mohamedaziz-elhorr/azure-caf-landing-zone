output "platform_mg_id" {
  value = azurerm_management_group.platform.id
}

output "landing_zones_mg_id" {
  value = azurerm_management_group.landing_zones.id
}

output "landing_zones_corp_mg_id" {
  value = azurerm_management_group.landing_zones_corp.id
}

output "landing_zones_online_mg_id" {
  value = azurerm_management_group.landing_zones_online.id
}

output "governance_initiative_id" {
  value = azurerm_policy_set_definition.landing_zone_governance.id
}
