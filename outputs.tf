output "workspace_url" {
  description = "Databricks workspace URL"
  value       = module.azure_resources.workspace_url
}

output "access_connector_id" {
  description = "Access Connector resource ID (needed for Unity Catalog setup)"
  value       = module.azure_resources.access_connector_id
}

output "storage_primary_dfs_endpoint" {
  description = "ADLS Gen2 DFS endpoint"
  value       = module.azure_resources.storage_primary_dfs_endpoint
}
