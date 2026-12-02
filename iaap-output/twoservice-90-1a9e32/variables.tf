variable "region" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "AZET-RG-Daas-Platform"
}

variable "extra_tags" {
  description = "Additional tags applied to all resources"
  type        = map(string)
  default     = {
    ManagedBy = "IAAP"
    environment = "prod"
    owner = "user@company.com"
    project = "twoservice-90"
    job_id = "1a9e3271-78e7-4803-b03c-e5d52399d053"
    project_folder = "twoservice-90-1a9e32"
  }
}

variable "redis_name" {
  description = "Globally unique name for the Azure Cache for Redis"
  type        = string
  default     = "twoservice-90-redis"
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
