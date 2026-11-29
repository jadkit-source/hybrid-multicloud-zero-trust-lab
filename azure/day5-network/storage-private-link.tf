resource "azurerm_private_dns_zone" "storage_blob" {
  name                = "privatelink.blob.core.windows.net"
  resource_group_name = azurerm_resource_group.zt.name

  tags = local.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "storage_blob" {
  name                  = "link-zt-vnet-blob"
  resource_group_name   = azurerm_resource_group.zt.name
  private_dns_zone_name = azurerm_private_dns_zone.storage_blob.name
  virtual_network_id    = azurerm_virtual_network.zt.id
  registration_enabled  = false

  tags = local.tags
}

resource "azurerm_private_endpoint" "storage_blob" {
  name                = "pe-zt-storage-blob"
  location            = local.location
  resource_group_name = azurerm_resource_group.zt.name
  subnet_id           = azurerm_subnet.private_endpoint.id

  private_service_connection {
    name                           = "psc-zt-storage-blob"
    private_connection_resource_id = azurerm_storage_account.protected.id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }

  private_dns_zone_group {
    name = "default"

    private_dns_zone_ids = [
      azurerm_private_dns_zone.storage_blob.id
    ]
  }

  tags = local.tags
}

output "storage_private_endpoint_ip" {
  value = azurerm_private_endpoint.storage_blob.private_service_connection[0].private_ip_address
}
