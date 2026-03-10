output "storage_credential_name" {
  value = databricks_storage_credential.this.name
}

output "external_location_url" {
  value = databricks_external_location.this.url
}

output "catalog_name" {
  value = databricks_catalog.this.name
}

output "schema_name" {
  value = databricks_schema.this.name
}

output "volume_raw_path" {
  value = "/Volumes/${databricks_catalog.this.name}/${databricks_schema.this.name}/raw"
}
