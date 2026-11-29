resource "azurerm_user_assigned_identity" "workload" {
  name                = "id-zt-workload"
  location            = local.location
  resource_group_name = azurerm_resource_group.zt.name

  tags = local.tags
}

resource "azurerm_role_assignment" "workload_keyvault" {
  scope                            = azurerm_key_vault.zt.id
  role_definition_name             = "Key Vault Secrets User"
  principal_id                     = azurerm_user_assigned_identity.workload.principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}

output "workload_identity_client_id" {
  value = azurerm_user_assigned_identity.workload.client_id
}

output "workload_identity_principal_id" {
  value = azurerm_user_assigned_identity.workload.principal_id
}
