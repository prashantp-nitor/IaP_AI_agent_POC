data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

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
  }, var.extra_tags)
}


# --- Import existing resource into state (idempotent on repeated apply) ---
import {
  to = module.redis.azurerm_redis_cache.this[0]
  id = "/subscriptions/sub1/resourceGroups/rg1/providers/Microsoft.Cache/Redis/mycache"
}
