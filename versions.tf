terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # ── Remote state (recommended once you're comfortable) ─────────────
  # Uncomment and create the storage account first. Shows reviewers you
  # understand state management beyond a local file.
  #
  # backend "azurerm" {
  #   resource_group_name  = "rg-tfstate"
  #   storage_account_name = "sttfstate<unique>"
  #   container_name       = "tfstate"
  #   key                  = "hub-spoke.tfstate"
  # }
}

provider "azurerm" {
  features {}
}
