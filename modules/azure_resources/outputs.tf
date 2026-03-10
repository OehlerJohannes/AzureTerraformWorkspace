output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "resource_group_id" {
  value = azurerm_resource_group.this.id
}

output "storage_account_id" {
  value = azurerm_storage_account.this.id
}

output "storage_account_name" {
  value = azurerm_storage_account.this.name
}

output "storage_primary_dfs_endpoint" {
  description = "ADLS Gen2 DFS endpoint (used by Unity Catalog)"
  value       = azurerm_storage_account.this.primary_dfs_endpoint
}

output "unity_catalog_container_name" {
  value = azurerm_storage_container.unity_catalog.name
}

output "access_connector_id" {
  description = "Resource ID of the Databricks Access Connector"
  value       = azurerm_databricks_access_connector.this.id
}

output "access_connector_principal_id" {
  description = "Managed identity principal ID of the Access Connector"
  value       = azurerm_databricks_access_connector.this.identity[0].principal_id
}

output "workspace_id" {
  value = azurerm_databricks_workspace.this.id
}

output "workspace_url" {
  description = "Databricks workspace URL"
  value       = "https://${azurerm_databricks_workspace.this.workspace_url}"
}
