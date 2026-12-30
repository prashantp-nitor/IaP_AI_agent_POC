# --- Monitoring & Observability ---

resource "azurerm_log_analytics_workspace" "stack_law" {
  name                = var.log_analytics_workspace_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_analytics_retention_days
  tags                = merge({ ManagedBy = "IAAP" }, var.extra_tags)
}
