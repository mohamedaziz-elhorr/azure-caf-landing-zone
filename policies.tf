resource "azurerm_policy_definition" "enforce_owner_tag" {
  name                = "enforce-owner-tag"
  policy_type         = "Custom"
  mode                = "All"
  management_group_id = data.azurerm_management_group.root.id
  display_name        = "Enforce Owner Tag"
  description         = "Requires all resources to have an 'owner' tag"

  policy_rule = file("${path.module}/policies/policy-enforce-tags.json")

  parameters = jsonencode({
    tagKey = {
      type = "String"
      metadata = {
        displayName = "Tag Key"
        description = "Name of the tag to enforce"
      }
      defaultValue = "owner"
    }
  })
}

resource "azurerm_policy_definition" "enforce_environment_tag" {
  name                = "enforce-environment-tag"
  policy_type         = "Custom"
  mode                = "All"
  management_group_id = data.azurerm_management_group.root.id
  display_name        = "Enforce Environment Tag"
  description         = "Requires all resources to have an 'environment' tag"

  policy_rule = file("${path.module}/policies/policy-enforce-tags.json")

  parameters = jsonencode({
    tagKey = {
      type = "String"
      metadata = {
        displayName = "Tag Key"
      }
      defaultValue = "environment"
    }
  })
}

resource "azurerm_policy_definition" "require_https" {
  name                = "require-https-storage"
  policy_type         = "Custom"
  mode                = "All"
  management_group_id = data.azurerm_management_group.root.id
  display_name        = "Require HTTPS for Storage Accounts"
  description         = "All storage accounts must require HTTPS only"

  policy_rule = file("${path.module}/policies/policy-require-https.json")
}

resource "azurerm_policy_definition" "restrict_regions" {
  name                = "restrict-approved-regions"
  policy_type         = "Custom"
  mode                = "All"
  management_group_id = data.azurerm_management_group.root.id
  display_name        = "Restrict Approved Regions"
  description         = "Deny resource creation outside approved regions"

  policy_rule = file("${path.module}/policies/policy-restrict-regions.json")

  parameters = jsonencode({
    allowedLocations = {
      type = "Array"
      metadata = {
        displayName = "Allowed locations"
        description = "The list of locations that resources can be deployed to"
        strongType  = "location"
      }
      defaultValue = [
        "westeurope",
        "northeurope"
      ]
    }
  })
}
