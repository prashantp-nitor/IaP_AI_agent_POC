# --- Azure Cache for Redis ---

module "redis" {
  source  = "Azure/avm-res-cache-redis/azurerm"
  version = "0.4.0"

  name = var.redis_name
  location = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku_name = var.sku_name
  capacity = var.capacity
  enable_non_ssl_port = false
  minimum_tls_version = "1.2"
  enable_telemetry = false
  tags = merge({
    ManagedBy = "IAAP"
    environment = "prod"
    owner = "user@company.com"
    project = "twoservice-32"
    job_id = "c5c7567e-826a-4579-af2c-5bdd4e276cfe"
    project_folder = "twoservice-32-c5c756"
  }, var.extra_tags)
}
