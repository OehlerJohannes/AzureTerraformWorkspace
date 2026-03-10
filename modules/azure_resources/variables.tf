variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "workspace_name" {
  description = "Name of the Databricks workspace"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the ADLS Gen2 storage account (3-24 chars, lowercase alphanumeric)"
  type        = string
}

variable "sku" {
  description = "Databricks workspace SKU: trial, standard, or premium"
  type        = string
  default     = "premium"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
