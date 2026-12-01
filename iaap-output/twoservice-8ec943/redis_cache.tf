# --- Azure Cache for Redis ---

module "redis" {
  source  = "Azure/avm-res-cache-redis/azurerm"
  version = "0.4.0"

  name = var.redis_name
  location = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku_name = var.sku_name
  family = var.family
  capacity = var.capacity
  enable_non_ssl_port = false
  minimum_tls_version = "1.2"
  enable_telemetry = false
  tags = merge({
    ManagedBy = "IAAP"
    environment = "prod"
    owner = "user@company.com"
    project = "twoservice"
    job_id = "8ec94347-2859-4e4f-a418-0d13b6a5045f"
    project_folder = "twoservice-8ec943"
  }, var.extra_tags)
}
