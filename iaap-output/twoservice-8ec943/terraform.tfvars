region = "eastus"
resource_group_name = "AZET-RG-Daas-Platform"
extra_tags = {
  ManagedBy = "IAAP"
  environment = "prod"
  owner = "user@company.com"
  project = "twoservice"
  job_id = "8ec94347-2859-4e4f-a418-0d13b6a5045f"
  project_folder = "twoservice-8ec943"
}
redis_name = "twoservice-redis"
sku_name = "Standard"
family = "C"
capacity = 1
