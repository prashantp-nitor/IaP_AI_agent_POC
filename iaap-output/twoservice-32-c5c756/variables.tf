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
    project = "twoservice-32"
    job_id = "c5c7567e-826a-4579-af2c-5bdd4e276cfe"
    project_folder = "twoservice-32-c5c756"
  }
}

variable "redis_name" {
  description = "Globally unique name for the Azure Cache for Redis"
  type        = string
  default     = "twoservice-32-redis"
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
