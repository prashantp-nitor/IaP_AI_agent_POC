region = "eastus"
resource_group_name = "AZET-RG-Daas-Platform"
extra_tags = {
  ManagedBy = "IAAP"
  environment = "prod"
  owner = "user@company.com"
  project = "twoservice-wo-1"
  job_id = "9032bf0f-f4a3-44b7-bb50-d217dedefd2a"
  project_folder = "twoservice-wo-1-9032bf"
}
vnet_name = "twoservice-wo-1-network"
address_space = [
  "10.0.0.0/16",
]
cluster_name = "twoservice-wo-1-aks"
kubernetes_version = "1.34"
node_count = 3
node_vm_size = "Standard_D2s_v3"
network_plugin = "azure"
network_policy = "azure"
dns_prefix = "twoservice-wo-1-aks"
enable_rbac = true
os_disk_size_gb = 30
