resource "azurerm_storage_container" "restricted" {
  name                  = "restricted-data"
  storage_account_id    = azurerm_storage_account.protected.id
  container_access_type = "private"
}

resource "azurerm_role_assignment" "workload_storage" {
  scope                            = azurerm_storage_container.restricted.id
  role_definition_name             = "Storage Blob Data Reader"
  principal_id                     = azurerm_user_assigned_identity.workload.principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}

output "restricted_container_id" {
  value = azurerm_storage_container.restricted.id
}
