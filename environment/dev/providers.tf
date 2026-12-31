terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "nextops-rg"
    storage_account_name = "nextopsaccstorage"
    container_name       = "nextopscontainer"
    key                  = "devtfstate"
  }
}

provider "azurerm" {
  features {}

  # Leave null to read from ARM_SUBSCRIPTION_ID environment variable
  subscription_id = var.subscription_id
}
