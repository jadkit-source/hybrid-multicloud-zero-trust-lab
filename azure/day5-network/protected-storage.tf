resource "azurerm_storage_account" "protected" {
  name                     = "stztlab${random_string.kv_suffix.result}"
  resource_group_name      = azurerm_resource_group.zt.name
  location                 = local.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"

  # Network protection
  public_network_access_enabled   = false
  allow_nested_items_to_be_public = false

  # Identity-based authentication
  shared_access_key_enabled       = false
  local_user_enabled              = false
  default_to_oauth_authentication = true

  # Transport security
  min_tls_version            = "TLS1_2"
  https_traffic_only_enabled = true

  # Data resilience
  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 7
    }

    container_delete_retention_policy {
      days = 7
    }
  }

  tags = local.tags
}

output "protected_storage_name" {
  value = azurerm_storage_account.protected.name
}
