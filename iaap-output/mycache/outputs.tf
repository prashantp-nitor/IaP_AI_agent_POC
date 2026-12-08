output "redis_name" {
  value = module.redis.name
}

output "redis_id" {
  value = module.redis.resource_id
}

output "hostname" {
  value = try(nonsensitive(module.redis.resource.hostname), module.redis.resource.hostname, null)
}

output "ssl_port" {
  value = try(nonsensitive(module.redis.resource.ssl_port), module.redis.resource.ssl_port, null)
}

output "port" {
  value = try(nonsensitive(module.redis.resource.port), module.redis.resource.port, null)
}

output "resource_group_name" {
  value = var.resource_group_name
}

output "location" {
  value = var.region
}
