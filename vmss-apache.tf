resource "azurerm_linux_virtual_machine_scale_set" "apache" {
  name                = "vmss-apache"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "Standard_B1s"
  instances           = 2
  admin_username      = "azureuser"

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("/home/farha/.ssh/id_ed25519.pub")
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  custom_data = base64encode(file("cloud-init/apache.sh"))

  network_interface {
    name    = "apache-nic"
    primary = true

    ip_configuration {
      name      = "internal"
      subnet_id = azurerm_subnet.vmss.id
      primary   = true
      application_gateway_backend_address_pool_ids = [
        for pool in azurerm_application_gateway.appgw.backend_address_pool :
        pool.id if pool.name == "apache-backend"
      ]

    }
  }
}
