variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "workspace_name" {
  description = "Used for naming network resources"
  type        = string
}

variable "databricks_workspace_id" {
  description = "Resource ID of the Databricks workspace (for the private endpoint)"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_address_prefix" {
  description = "Address prefix for the Databricks public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_address_prefix" {
  description = "Address prefix for the Databricks private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "privatelink_subnet_address_prefix" {
  description = "Address prefix for the private endpoints subnet"
  type        = string
  default     = "10.0.3.0/24"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
