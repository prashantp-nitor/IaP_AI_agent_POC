# --- User-Assigned Managed Identity ---

resource "azurerm_user_assigned_identity" "app" {
  name                = var.user_assigned_identity_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  tags                = merge({ ManagedBy = "IAAP" }, var.extra_tags)
}
