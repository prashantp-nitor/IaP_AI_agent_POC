variable "region" {
  description = "Azure region for all resources"
  type        = string
  default     = "westus"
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
    project = "twoservice-12"
    job_id = "22395869-4321-4cc4-95d0-6a35a9c8a5ed"
    project_folder = "twoservice-12-223958"
  }
}

variable "redis_name" {
  description = "Globally unique name for the Azure Cache for Redis"
  type        = string
  default     = "twoservice-12-redis"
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
