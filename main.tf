terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
  skip_provider_registration = false
}

data "azurerm_client_config" "current" {}

# Root management group (typically already exists in tenant)
data "azurerm_management_group" "root" {
  name = data.azurerm_client_config.current.tenant_id
}
