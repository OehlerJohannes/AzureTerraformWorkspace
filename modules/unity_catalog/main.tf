# -------------------------------------------------------------------
# Storage Credential (links the Access Connector to Unity Catalog)
# -------------------------------------------------------------------
resource "databricks_storage_credential" "this" {
  name = var.storage_credential_name

  azure_managed_identity {
    access_connector_id = var.access_connector_id
  }

  comment = "Managed by Terraform"
}

# -------------------------------------------------------------------
# External Location (points to the ADLS Gen2 container)
# -------------------------------------------------------------------
resource "databricks_external_location" "this" {
  name            = var.external_location_name
  url             = "abfss://${var.container_name}@${var.storage_account_name}.dfs.core.windows.net/"
  credential_name = databricks_storage_credential.this.name

  comment = "Managed by Terraform"
}

# -------------------------------------------------------------------
# Catalog
# -------------------------------------------------------------------
resource "databricks_catalog" "this" {
  name         = var.catalog_name
  storage_root = databricks_external_location.this.url

  comment = "Managed by Terraform"
}

# -------------------------------------------------------------------
# Schema
# -------------------------------------------------------------------
resource "databricks_schema" "this" {
  catalog_name = databricks_catalog.this.name
  name         = var.schema_name

  comment = "Managed by Terraform"
}

# -------------------------------------------------------------------
# Volume (raw)
# -------------------------------------------------------------------
resource "databricks_volume" "raw" {
  catalog_name = databricks_catalog.this.name
  schema_name  = databricks_schema.this.name
  name         = "raw"
  volume_type  = "MANAGED"

  comment = "Managed by Terraform"
}
