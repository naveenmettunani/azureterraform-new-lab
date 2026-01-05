# resource "azurerm_storage_account" "mystorage1" {
#   name                     = "unknownstorage"
#   resource_group_name      = data.azurerm_resource_group.example.name
#   location                 = data.azurerm_resource_group.example.location # implicit dependency
#   account_tier             = "Standard"
#   account_replication_type = "LRS"

# tags = {
#   environment = local.common_tags.environment
# }
# }