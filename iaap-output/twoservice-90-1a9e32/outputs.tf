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
  value       = try(module.redis.resource.hostname, null)
}

output "redis_ssl_port" {
  description = "Redis Cache SSL Port"
  value       = try(module.redis.resource.ssl_port, null)
}
