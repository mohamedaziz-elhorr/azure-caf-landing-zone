resource "azurerm_policy_set_definition" "landing_zone_governance" {
  name                = "lz-governance-initiative"
  policy_type         = "Custom"
  management_group_id = data.azurerm_management_group.root.id
  display_name        = "Landing Zone Governance Initiative"
  description         = "Core governance policies for all landing zones"

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.enforce_owner_tag.id
    reference_id         = "enforce-owner-tag"
    parameters = jsonencode({
      tagKey = {
        value = "owner"
      }
    })
  }

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.enforce_environment_tag.id
    reference_id         = "enforce-environment-tag"
    parameters = jsonencode({
      tagKey = {
        value = "environment"
      }
    })
  }

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.require_https.id
    reference_id         = "require-https"
  }

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.restrict_regions.id
    reference_id         = "restrict-regions"
    parameters = jsonencode({
      allowedLocations = {
        value = [
          "westeurope",
          "northeurope"
        ]
      }
    })
  }
}

# Assign the initiative to landing zones
resource "azurerm_management_group_policy_assignment" "landing_zones" {
  name                 = "lz-governance-initiative"
  policy_definition_id = azurerm_policy_set_definition.landing_zone_governance.id
  management_group_id  = azurerm_management_group.landing_zones.id
  enforce              = true
}

# Assign region restriction to platform
resource "azurerm_management_group_policy_assignment" "platform_regions" {
  name                 = "restrict-regions"
  policy_definition_id = azurerm_policy_definition.restrict_regions.id
  management_group_id  = azurerm_management_group.platform.id
  enforce              = true

  parameters = jsonencode({
    allowedLocations = {
      value = [
        "westeurope",
        "northeurope"
      ]
    }
  })
}
