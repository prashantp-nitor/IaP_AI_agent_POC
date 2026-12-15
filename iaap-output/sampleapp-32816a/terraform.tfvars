region = "eastus"
resource_group_name = "AZET-RG-Daas-Platform"
extra_tags = {
  ManagedBy = "IAAP"
  environment = "prod"
  owner = "user@company.com"
  project = "sampleapp"
  job_id = "32816a98-dba4-4dfa-b7c4-c56628e1cd42"
  project_folder = "sampleapp-32816a"
}
vnet_name = "sampleapp-network"
address_space = [
  "10.0.0.0/16",
]
cluster_name = "sampleapp-aks"
kubernetes_version = "1.34"
node_count = 3
node_vm_size = "Standard_D2s_v3"
network_plugin = "azure"
network_policy = "azure"
dns_prefix = "sampleapp-aks"
enable_rbac = true
os_disk_size_gb = 30
