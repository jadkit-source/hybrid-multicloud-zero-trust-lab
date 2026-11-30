resource "azurerm_management_lock" "protected_storage" {
  name       = "lock-zt-protected-storage"
  scope      = azurerm_storage_account.protected.id
  lock_level = "CanNotDelete"

  notes = "Protect Zero Trust storage against accidental deletion."
}
