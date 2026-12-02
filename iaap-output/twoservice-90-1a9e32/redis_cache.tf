# --- Azure Cache for Redis ---

module "redis" {
  source  = "Azure/avm-res-cache-redis/azurerm"
  version = "0.4.0"

  name = var.redis_name
  location = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku_name = var.sku_name
  capacity = var.capacity
  zones = var.sku_name == "Premium" ? ["1", "2", "3"] : null
  enable_non_ssl_port = false
  minimum_tls_version = "1.2"
  enable_telemetry = false
  tags = merge({
    ManagedBy = "IAAP"
    environment = "prod"
    owner = "user@company.com"
    project = "twoservice-90"
    job_id = "1a9e3271-78e7-4803-b03c-e5d52399d053"
    project_folder = "twoservice-90-1a9e32"
  }, var.extra_tags)
}
