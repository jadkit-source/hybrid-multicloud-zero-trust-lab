variable "enable_recovery_environment" {
  description = "Deploy temporary isolated recovery infrastructure"
  type        = bool
  default     = false
}

resource "azurerm_subnet" "recovery" {
  count = var.enable_recovery_environment ? 1 : 0

  name                            = "snet-recovery"
  resource_group_name             = azurerm_resource_group.zt.name
  virtual_network_name            = azurerm_virtual_network.zt.name
  address_prefixes                = ["10.50.3.0/27"]
  default_outbound_access_enabled = false
}

resource "azurerm_network_security_group" "recovery" {
  count = var.enable_recovery_environment ? 1 : 0

  name                = "nsg-zt-recovery"
  location            = local.location
  resource_group_name = azurerm_resource_group.zt.name
  tags                = local.tags

  security_rule {
    name                       = "Deny-All-Inbound"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-Storage-HTTPS"
    priority                   = 200
    direction                  = "Outbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "10.50.3.0/27"
    destination_address_prefix = "${azurerm_private_endpoint.storage_blob.private_service_connection[0].private_ip_address}/32"
  }

  security_rule {
    name                       = "Deny-All-Outbound"
    priority                   = 300
    direction                  = "Outbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "recovery" {
  count = var.enable_recovery_environment ? 1 : 0

  subnet_id                 = azurerm_subnet.recovery[0].id
  network_security_group_id = azurerm_network_security_group.recovery[0].id
}
