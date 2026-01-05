# resource "azurerm_linux_virtual_machine" "vm" {
#   name                = "example-machine"
#   resource_group_name = data.azurerm_resource_group.example.name
#   location            = data.azurerm_resource_group.example.location
#   size                = "Standard_B2s"
#   admin_username      = "adminuser"
#   network_interface_ids = [
#     azurerm_network_interface.nic.id,
#   ]

#   admin_ssh_key {
#     username   = "adminuser"
#     public_key = tls_private_key.example_ssh.public_key_openssh
#   }


#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "Canonical"
#     offer     = "UbuntuServer"
#     sku       = "16.04-LTS"
#     version   = "latest"
#   }
# }

# resource "azurerm_virtual_machine" "main" {
#   name                  = "${var.environment}-vm"
#   location              = data.azurerm_resource_group.example.location
#   resource_group_name   = data.azurerm_resource_group.example.name
#   network_interface_ids = [azurerm_network_interface.main.id]
#   vm_size               = var.allowed_vm_size[0]

#   # Uncomment this line to delete the OS disk automatically when deleting the VM
#    delete_os_disk_on_termination = true

#   # Uncomment this line to delete the data disks automatically when deleting the VM
#   # delete_data_disks_on_termination = true

#   storage_image_reference {
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = var.vm_config.sku
#     version   = var.vm_config.version
#   }
#   storage_os_disk {
#     name              = "myosdisk1"
#     caching           = "ReadWrite"
#     create_option     = "FromImage"
#     managed_disk_type = "Standard_LRS"
#     disk_size_gb = var.storage_os_disk
#   }
#   os_profile {
#     computer_name  = "hostname"
#     admin_username = "testadmin"
#     admin_password = "password@123"
#   }
#   os_profile_linux_config {
#     disable_password_authentication = false
#   }
#   tags = {
#     environment = var.resource_tags["environment"]
#     managed_by  = var.resource_tags["managed_by"]
#     department  = var.resource_tags["department"]
#   }
# }