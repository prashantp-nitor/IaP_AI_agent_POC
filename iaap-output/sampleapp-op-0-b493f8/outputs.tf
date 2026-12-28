output "resource_group_name" {
  description = "Name of the resource group"
  value       = data.azurerm_resource_group.rg.name
}

output "location" {
  description = "Azure region"
  value       = var.region
}

output "vnet_id" {
  description = "Virtual Network ID"
  value       = module.vnet.resource_id
}

output "vnet_name" {
  description = "Virtual Network Name"
  value       = module.vnet.name
}

output "cluster_name" {
  description = "Name of the AKS cluster"
  value       = module.aks.name
}

output "cluster_id" {
  description = "ID of the AKS cluster"
  value       = module.aks.resource_id
}

output "managed_identity_id" {
  description = "User Assigned Managed Identity ID"
  value       = azurerm_user_assigned_identity.app.id
}

output "managed_identity_client_id" {
  description = "User Assigned Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.app.client_id
}

output "managed_identity_principal_id" {
  description = "User Assigned Managed Identity Principal ID"
  value       = azurerm_user_assigned_identity.app.principal_id
}

output "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID"
  value       = azurerm_log_analytics_workspace.stack_law.id
}

output "backup_vault_name" {
  description = "Recovery Services Vault name"
  value       = azurerm_recovery_services_vault.backup.name
}

output "backup_vault_id" {
  description = "Recovery Services Vault ID"
  value       = azurerm_recovery_services_vault.backup.id
}
