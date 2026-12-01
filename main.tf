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

locals {
  managed_resource_name = "databricks-managed-resource-group"
  location              = "eastus"
}

# Create a resource group
resource "azurerm_resource_group" "rg" {
  name     = "databricks"
  location = local.location
}

resource "azurerm_network_watcher" "nw" {
  name = "NetworkWatcherRG"
  location = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "terraform_data" "managed_rg_cleanup" {
  input = local.managed_resource_name

  provisioner "local-exec" {
    when       = destroy
    command    = "az group delete -n ${self.input} --yes"
    on_failure = continue
  }
}

# Create Azure Databricks Workspace
resource "azurerm_databricks_workspace" "dw" {
  name                = "databricks-prep"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  # trial/premium
  ## trial: DBU free for 14 days but not compatible with Azure Free.
  ## If you're using Azure Free, use premium instead.
  sku = "trial"

  managed_resource_group_name = local.managed_resource_name

  depends_on = [terraform_data.managed_rg_cleanup]

  custom_parameters {
    # Changing to false to not NAT gateway creation, save about 30 USD/Month.
    ## but each cluster will have a Public IP
    ## not recommended for productive environments this is just to save money
    no_public_ip = false
  }
}

# Output
output "databricks_host" {
  value = "https://${azurerm_databricks_workspace.dw.workspace_url}"
}
