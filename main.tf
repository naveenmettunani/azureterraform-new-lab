

# Create (and display) an SSH key
resource "tls_private_key" "example_ssh" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key_pem" {
  content  = tls_private_key.example_ssh.private_key_pem
  filename = "${path.module}/id_rsa"
  file_permission = "0600"
}

# resource "azurerm_storage_account" "mystorage1" {
#   count = length(var.storage_account_name)
#   name                     = var.storage_account_name[count.index]
#   resource_group_name      = data.azurerm_resource_group.example.name
#   location                 = data.azurerm_resource_group.example.location # implicit dependency
#   account_tier             = "Standard"
#   account_replication_type = "GRS"

# tags = {
#   environment = local.common_tags.environment
# }
# }


#--LIFECYCLE----------------------------
resource "azurerm_storage_account" "mystorage1" {
  lifecycle {
    #create_before_destroy = true
    #ignore_changes = [ tags ]
    #replace_triggered_by = [ azurerm_storage_account.mystorage1.id ]
    prevent_destroy = true
  }
  for_each                 = var.storage_account_name
  name                     = each.value
  resource_group_name      = data.azurerm_resource_group.example.name
  location                 = data.azurerm_resource_group.example.location # implicit dependency
  account_tier             = "Standard"
  account_replication_type = "LRS"

tags = local.common_tags
}

output "resource_group_name" {
  value = data.azurerm_resource_group.example.name
}

output "storage_name" {
  value = [for i in azurerm_storage_account.mystorage1: i.name]
  
}





