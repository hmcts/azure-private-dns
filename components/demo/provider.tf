provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

# Split-horizon DNS: sit.nl.cjscp.org.uk needs a different ccp-marketplace answer for demo than
# for dev, but one zone's records are shared by every VNet linked to it. So demo gets its own zone
# object (same name, different resource group) in the DTS-SPS-DEMO subscription, linked only to
# demo's VNet, rather than reusing dev's copy in core-infra-intsvc-rg.
provider "azurerm" {
  alias = "sps_platform_demo"

  features {}
  resource_provider_registrations = "none"

  subscription_id = var.sps_platform_demo_subscription_id
}

terraform {
  required_version = ">= 1.8.0"

  backend "azurerm" {}

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.51.0"
    }
  }
}