variable "enable_seed_identity" {
  type    = bool
  default = false
}

resource "azurerm_role_assignment" "seed_keyvault" {
  count = var.enable_seed_identity ? 1 : 0

  scope                            = azurerm_key_vault.zt.id
  role_definition_name             = "Key Vault Secrets Officer"
  principal_id                     = azurerm_linux_virtual_machine.workload.identity[0].principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "seed_storage" {
  count = var.enable_seed_identity ? 1 : 0

  scope                            = azurerm_storage_container.restricted.id
  role_definition_name             = "Storage Blob Data Contributor"
  principal_id                     = azurerm_linux_virtual_machine.workload.identity[0].principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}
