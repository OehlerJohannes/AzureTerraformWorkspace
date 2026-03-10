# -------------------------------------------------------------------
# Resource Group
# -------------------------------------------------------------------
resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# -------------------------------------------------------------------
# Storage Account (ADLS Gen2)
# -------------------------------------------------------------------
resource "azurerm_storage_account" "this" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.this.name
  location                 = azurerm_resource_group.this.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  is_hns_enabled           = true # ADLS Gen2

  tags = var.tags
}

resource "azurerm_storage_container" "unity_catalog" {
  name                  = "unity-catalog"
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = "private"
}

# -------------------------------------------------------------------
# Databricks Access Connector (for Unity Catalog / managed identity)
# -------------------------------------------------------------------
resource "azurerm_databricks_access_connector" "this" {
  name                = "adb-connector-${var.workspace_name}"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

# Grant the Access Connector's managed identity Storage Blob Data Contributor
# on the storage account so Unity Catalog can read/write
resource "azurerm_role_assignment" "connector_storage" {
  scope                = azurerm_storage_account.this.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_databricks_access_connector.this.identity[0].principal_id
}

# -------------------------------------------------------------------
# Databricks Workspace
# -------------------------------------------------------------------
resource "azurerm_databricks_workspace" "this" {
  name                        = var.workspace_name
  resource_group_name         = azurerm_resource_group.this.name
  location                    = azurerm_resource_group.this.location
  sku                         = var.sku
  managed_resource_group_name = "rg-${var.workspace_name}-managed"

  tags = var.tags
}
