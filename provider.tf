provider "azurerm" {
  features {}
  subscription_id = "85808489-9b0d-4fe5-b221-963f699da40d"
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-vmss-appgw-eastus2"
  location = "East US 2"
}
