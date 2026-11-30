resource "azurerm_role_assignment" "recovery_storage" {
  count = var.enable_recovery_environment ? 1 : 0

  scope                            = azurerm_storage_container.recovery_test[0].id
  role_definition_name             = "Storage Blob Data Contributor"
  principal_id                     = azurerm_linux_virtual_machine.recovery[0].identity[0].principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}

output "recovery_identity_principal_id" {
  value = var.enable_recovery_environment ? azurerm_linux_virtual_machine.recovery[0].identity[0].principal_id : null
}

output "recovery_vm_private_ip" {
  value = var.enable_recovery_environment ? azurerm_network_interface.recovery[0].private_ip_address : null
}
