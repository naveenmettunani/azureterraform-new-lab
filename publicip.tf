# resource "azurerm_public_ip" "pip" {
#   name                = "example-public-ip"
#   location            = data.azurerm_resource_group.example.location
#   resource_group_name = data.azurerm_resource_group.example.name
#   allocation_method   = "Dynamic"
#   sku                 = "Basic"
# }