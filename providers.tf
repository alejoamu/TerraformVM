terraform {
  required_version = ">=1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }

  # Estado local (comentar la línea de abajo si quieres backend remoto)
  # backend "azurerm" {}
}

provider "azurerm" {
  features {}
  # Subscription, tenant, client will be sourced from Azure CLI or env vars
}