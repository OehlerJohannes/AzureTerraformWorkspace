variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region (e.g. westeurope, germanywestcentral)"
  type        = string
  default     = "westeurope"
}

variable "workspace_name" {
  description = "Name of the Databricks workspace"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the ADLS Gen2 storage account"
  type        = string
}

variable "databricks_sku" {
  description = "Databricks workspace SKU: trial, standard, or premium"
  type        = string
  default     = "premium"
}

variable "catalog_name" {
  description = "Name of the Unity Catalog catalog to create"
  type        = string
  default     = "test"
}

variable "schema_name" {
  description = "Name of the schema to create inside the catalog"
  type        = string
  default     = "johannes_oehler"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
