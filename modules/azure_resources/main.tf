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
# Databricks Workspace (VNet injection, no public IP, private only)
# -------------------------------------------------------------------
resource "azurerm_databricks_workspace" "this" {
  name                          = var.workspace_name
  resource_group_name           = azurerm_resource_group.this.name
  location                      = azurerm_resource_group.this.location
  sku                           = var.sku
  managed_resource_group_name   = "rg-${var.workspace_name}-managed"
  public_network_access_enabled = false
  network_security_group_rules_required = "NoAzureDatabricksRules"

  custom_parameters {
    no_public_ip                                         = true
    virtual_network_id                                   = var.vnet_id
    public_subnet_name                                   = var.public_subnet_name
    private_subnet_name                                  = var.private_subnet_name
    public_subnet_network_security_group_association_id  = var.public_nsg_id
    private_subnet_network_security_group_association_id = var.private_nsg_id
  }

  tags = var.tags
}

# -------------------------------------------------------------------
# Private Endpoint — Databricks backend (databricks_ui_api)
# -------------------------------------------------------------------
resource "azurerm_private_endpoint" "databricks_backend" {
  name                = "pe-${var.workspace_name}-backend"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  subnet_id           = var.pe_subnet_id
  tags                = var.tags

  private_service_connection {
    name                           = "psc-${var.workspace_name}-backend"
    private_connection_resource_id = azurerm_databricks_workspace.this.id
    is_manual_connection           = false
    subresource_names              = ["databricks_ui_api"]
  }

  private_dns_zone_group {
    name                 = "dns-group-databricks"
    private_dns_zone_ids = [var.private_dns_zone_id]
  }
}
