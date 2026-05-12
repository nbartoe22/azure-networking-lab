terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.49.0"

    }
  }
}
 provider "azurerm" {
  features {}
  subscription_id = var.azure_subscription_id

 }
resource "azurerm_resource_group" "this" {
  name = "rg-${var.environment}-${var.common_name}"
  location = var.location

}


 resource "azurerm_virtual_network" "this" {
  name = "vnet-${var.environment}-beginner-networking"
  resource_group_name = azurem_resource_group.this.name
  location = azurerm_resource_group.this.location
  address_space = var.vnet_address_space

 }

 resource "azurerm_subnet" "application" {
  name = "application-subnet"
  virtual_network_name = azurerm_virtual_network.this.name
  resource_group_name = azurerm_resource_group.this.name
  address_prefixes = var.application_subnet
 }

  resource "azurerm_subnet" "database" {
  name = "database-subnet"
  virtual_network_name = azurerm_virtual_network.this.name
  resource_group_name = azurerm_resource_group.this.name
  address_prefixes = var.database_subnet
    
  }