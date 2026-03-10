variable "access_connector_id" {
  description = "Resource ID of the Databricks Access Connector"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the ADLS Gen2 storage account"
  type        = string
}

variable "container_name" {
  description = "Storage container name"
  type        = string
  default     = "unity-catalog"
}

variable "storage_credential_name" {
  description = "Name of the Unity Catalog storage credential"
  type        = string
  default     = "sc-unity-catalog"
}

variable "external_location_name" {
  description = "Name of the Unity Catalog external location"
  type        = string
  default     = "el-unity-catalog"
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
