# resource "azurerm_subnet" "subnet" {
#   name                 = "internal"
#   resource_group_name  = data.azurerm_resource_group.example.name
#   virtual_network_name = azurerm_virtual_network.virtualnw.name
#   address_prefixes     = ["10.0.2.0/24"]
# }

# resource "azurerm_subnet" "main" {
#   name                 = "internal-new"
#   resource_group_name  = data.azurerm_resource_group.example.name
#   virtual_network_name = azurerm_virtual_network.main.name
#   address_prefixes     = ["${element(var.network_config, 1)}/${element(var.network_config, 2)}"]
# }