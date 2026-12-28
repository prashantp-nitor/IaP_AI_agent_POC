region = "eastus"
resource_group_name = "AZET-RG-Daas-Platform"
extra_tags = {
  ManagedBy = "IAAP"
  environment = "prod"
  owner = "user@company.com"
  project = "sampleapp-op-0"
  job_id = "b493f8f0-aa00-4754-8df0-2b6c1cffd65b"
  project_folder = "sampleapp-op-0-b493f8"
}
vnet_name = "sampleapp-op-0-network"
address_space = [
  "10.0.0.0/16",
]
cluster_name = "sampleapp-op-0-aks"
kubernetes_version = "1.34"
node_count = 1
node_vm_size = "Standard_D2s_v3"
network_plugin = "azure"
network_policy = "azure"
dns_prefix = "sampleapp-op-0-aks"
enable_rbac = true
os_disk_size_gb = 30
user_assigned_identity_name = "sampleapp-op-0-b493f8-identity"
log_analytics_workspace_name = "sampleapp-op-0-b493f8-law"
log_analytics_retention_days = 30
backup_vault_name = "sampleapp-op-0-b493f8-rsv"
backup_retention_days = 14
