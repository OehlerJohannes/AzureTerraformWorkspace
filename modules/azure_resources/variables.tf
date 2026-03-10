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

variable "vnet_id" {
  description = "ID of the VNet for VNet injection"
  type        = string
}

variable "public_subnet_name" {
  description = "Name of the Databricks public subnet"
  type        = string
}

variable "private_subnet_name" {
  description = "Name of the Databricks private subnet"
  type        = string
}

variable "public_nsg_id" {
  description = "NSG association ID for the public subnet"
  type        = string
}

variable "private_nsg_id" {
  description = "NSG association ID for the private subnet"
  type        = string
}

variable "pe_subnet_id" {
  description = "Subnet ID for the private endpoint"
  type        = string
}

variable "private_dns_zone_id" {
  description = "Resource ID of the privatelink.azuredatabricks.net DNS zone"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
