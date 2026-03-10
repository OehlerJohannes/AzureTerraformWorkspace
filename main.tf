terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.110"
    }
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.50"
    }
  }

  backend "azurerm" {
    resource_group_name  = "azure-training"
    storage_account_name = "adlstfstatejoe"
    container_name       = "tfstate"
    key                  = "databricks.tfstate"
  }
}

provider "azurerm" {
  features {}
}

provider "databricks" {
  host = module.azure_resources.workspace_url
}

module "networking" {
  source = "./modules/networking"

  resource_group_name = var.resource_group_name
  location            = var.location
  workspace_name      = var.workspace_name
  tags                = var.tags
}

module "azure_resources" {
  source = "./modules/azure_resources"

  resource_group_name  = var.resource_group_name
  location             = var.location
  workspace_name       = var.workspace_name
  storage_account_name = var.storage_account_name
  sku                  = var.databricks_sku
  tags                 = var.tags

  # VNet injection + private endpoint
  vnet_id             = module.networking.vnet_id
  public_subnet_name  = module.networking.public_subnet_name
  private_subnet_name = module.networking.private_subnet_name
  public_nsg_id       = module.networking.public_nsg_id
  private_nsg_id      = module.networking.private_nsg_id
  pe_subnet_id        = module.networking.privatelink_subnet_id
  private_dns_zone_id = module.networking.private_dns_zone_id
}

module "unity_catalog" {
  source = "./modules/unity_catalog"

  access_connector_id  = module.azure_resources.access_connector_id
  storage_account_name = module.azure_resources.storage_account_name
  container_name       = module.azure_resources.unity_catalog_container_name
  catalog_name         = var.catalog_name
  schema_name          = var.schema_name
}
