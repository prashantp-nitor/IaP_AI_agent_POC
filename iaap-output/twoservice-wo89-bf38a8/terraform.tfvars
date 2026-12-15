region = "eastus"
resource_group_name = "AZET-RG-Daas-Platform"
extra_tags = {
  ManagedBy = "IAAP"
  environment = "prod"
  owner = "user@company.com"
  project = "twoservice-wo89"
  job_id = "bf38a8e9-f022-42ec-b8f7-5801f95caabc"
  project_folder = "twoservice-wo89-bf38a8"
}
vnet_name = "twoservice-wo89-network"
address_space = [
  "10.0.0.0/16",
]
cluster_name = "twoservice-wo89-aks"
kubernetes_version = "1.34"
node_count = 3
node_vm_size = "Standard_D2s_v3"
network_plugin = "azure"
network_policy = "azure"
dns_prefix = "twoservice-wo89-aks"
enable_rbac = true
os_disk_size_gb = 30
