# --- VM Backup & Recovery Services Vault ---

resource "azurerm_recovery_services_vault" "backup" {
  name                = var.backup_vault_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku                 = "Standard"
  soft_delete_enabled = true
  tags                = merge({ ManagedBy = "IAAP" }, var.extra_tags)
}

resource "azurerm_backup_policy_vm" "daily" {
  name                = "${var.backup_vault_name}-daily-policy"
  resource_group_name = data.azurerm_resource_group.rg.name
  recovery_vault_name = azurerm_recovery_services_vault.backup.name

  backup {
    frequency = "Daily"
    time      = "23:00"
  }

  retention_daily {
    count = var.backup_retention_days
  }
}
