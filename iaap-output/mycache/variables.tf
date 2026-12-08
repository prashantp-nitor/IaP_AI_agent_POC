variable "region" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg1"
}

variable "redis_name" {
  description = "Globally unique name for the Azure Cache for Redis"
  type        = string
  default     = "mycache"
}

variable "sku_name" {
  description = "SKU tier of Redis (Basic, Standard, Premium)"
  type        = string
  default     = "Standard"
}

variable "capacity" {
  description = "Size/capacity of the Redis cache"
  type        = number
  default     = 1
}

variable "extra_tags" {
  description = "Additional tags applied to all resources"
  type        = map(string)
  default     = {}
}
