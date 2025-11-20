terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=3.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "terraform-azure"
    storage_account_name = "backendazureterraform"
    container_name       = "backend"
    key                  = "prod-infra.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
