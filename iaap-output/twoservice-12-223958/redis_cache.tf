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
    project = "twoservice-12"
    job_id = "22395869-4321-4cc4-95d0-6a35a9c8a5ed"
    project_folder = "twoservice-12-223958"
  }, var.extra_tags)
}
