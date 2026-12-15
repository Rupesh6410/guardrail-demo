terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
}

resource "azurerm_resource_group" "platform" {
  name     = "rg-guardrail-platform"
  location = "Central India"

  tags = {
    project     = "guardrail"
    environment = "development"
    managed_by  = "terraform"
  }
}
