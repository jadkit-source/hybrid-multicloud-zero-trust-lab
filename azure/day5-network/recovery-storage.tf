resource "azurerm_storage_container" "recovery_test" {
  count = var.enable_recovery_environment ? 1 : 0

  name                  = "recovery-test"
  storage_account_id    = azurerm_storage_account.protected.id
  container_access_type = "private"
}
