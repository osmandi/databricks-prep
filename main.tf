terraform {

  # Set the backend
  backend "azurerm" {}

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}

# Create a resource group
resource "azurerm_resource_group" "rg" {
  name     = "databricks"
  location = "eastus"
}

# Create Azure Databricks Workspace
resource "azurerm_databricks_workspace" "dw" {
  name                = "databricks-prep"
  resource_group_name = azurerm_resource_group.rg.name
  location           = azurerm_resource_group.rg.location
  sku                 = "premium"
}

