# resource "azurerm_virtual_network" "virtualnw" {
#   name                = "vnet1"
#   address_space       = ["10.0.0.0/16"]
#   location            = data.azurerm_resource_group.example.location
#   resource_group_name = data.azurerm_resource_group.example.name
# }

# resource "azurerm_virtual_network" "main" {
#   name                = "${var.environment}-network"
#   address_space       = [element(var.network_config,0)]
#   location            = data.azurerm_resource_group.example.location
#   resource_group_name = data.azurerm_resource_group.example.name
# }