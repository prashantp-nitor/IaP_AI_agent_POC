region = "eastus"
resource_group_name = "AZET-RG-Daas-Platform"
extra_tags = {
  ManagedBy = "IAAP"
  environment = "prod"
  owner = "user@company.com"
  project = "samplerag"
  job_id = "bc9391d7-d97e-44aa-b0ad-22743a0e132f"
  project_folder = "samplerag-bc9391"
}
vnet_name = "samplerag-network"
address_space = [
  "10.0.0.0/16",
]
cluster_name = "samplerag-aks"
kubernetes_version = "1.34"
node_count = 3
node_vm_size = "Standard_D2s_v3"
network_plugin = "azure"
network_policy = "azure"
dns_prefix = "samplerag-aks"
enable_rbac = true
os_disk_size_gb = 30
