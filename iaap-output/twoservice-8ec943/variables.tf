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
    project = "twoservice"
    job_id = "8ec94347-2859-4e4f-a418-0d13b6a5045f"
    project_folder = "twoservice-8ec943"
  }
}

variable "redis_name" {
  description = "Globally unique name for the Azure Cache for Redis"
  type        = string
  default     = "twoservice-redis"
}

variable "sku_name" {
  description = "SKU tier of Redis (Basic, Standard, Premium)"
  type        = string
  default     = "Standard"
}

variable "family" {
  description = "SKU family (C for Basic/Standard, P for Premium)"
  type        = string
  default     = "C"
}

variable "capacity" {
  description = "Size/capacity of the Redis cache"
  type        = number
  default     = 1
}
