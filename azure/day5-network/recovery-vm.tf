resource "azurerm_network_interface" "recovery" {
  count = var.enable_recovery_environment ? 1 : 0

  name                = "nic-zt-recovery01"
  location            = local.location
  resource_group_name = azurerm_resource_group.zt.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.recovery[0].id
    private_ip_address_allocation = "Dynamic"
  }

  tags = local.tags
}

resource "azurerm_linux_virtual_machine" "recovery" {
  count = var.enable_recovery_environment ? 1 : 0

  name                = "vm-zt-recovery01"
  resource_group_name = azurerm_resource_group.zt.name
  location            = local.location
  size                = "Standard_D2alds_v7"

  admin_username                  = "ztadmin"
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.recovery[0].id
  ]

  admin_ssh_key {
    username   = "ztadmin"
    public_key = file(var.workload_ssh_public_key_path)
  }

  identity {
    type = "SystemAssigned"
  }

  secure_boot_enabled = true
  vtpm_enabled        = true
  provision_vm_agent  = true

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
    disk_size_gb         = 30
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  boot_diagnostics {}

  tags = local.tags

  depends_on = [
    azurerm_subnet_network_security_group_association.recovery
  ]
}
