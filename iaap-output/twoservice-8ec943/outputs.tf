output "resource_group_name" {
  description = "Name of the resource group"
  value       = data.azurerm_resource_group.rg.name
}

output "location" {
  description = "Azure region"
  value       = var.region
}

output "redis_hostname" {
  description = "Redis Cache Hostname"
  value       = azurerm_redis_cache.redis.hostname
}

output "redis_ssl_port" {
  description = "Redis Cache SSL Port"
  value       = azurerm_redis_cache.redis.ssl_port
}
