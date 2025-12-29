# Note: Unity Catalog setup requires additional configuration:
# 1. Either use Default Storage (via UI) or register IAM role for external storage
# 2. Create catalog with managed location or storage_root
# 
# For now, these resources are commented out. You can:
# - Create catalogs/schemas manually via Databricks UI
# - Or uncomment and configure after setting up storage credentials

# # Create a Unity Catalog catalog with managed location
# resource "databricks_catalog" "main" {
#   name    = "${var.project_name}_${var.environment}_catalog"
#   comment = "Main catalog for ${var.environment} environment"
#   properties = {
#     purpose = "production"
#   }
#   # Option 1: Use managed location (requires Unity Catalog admin to create managed location first)
#   # managed_location = "s3://${aws_s3_bucket.databricks_workspace.bucket}/catalog"
#   
#   # Option 2: Use storage_root (requires IAM role to be registered in Databricks first)
#   # storage_root = "s3://${aws_s3_bucket.databricks_workspace.bucket}/catalog"
# }
#
# # Schema in the Unity Catalog
# resource "databricks_schema" "bronze" {
#   catalog_name = databricks_catalog.main.name
#   name         = "bronze"
#   comment      = "Bronze layer schema for raw data"
# }
#
# resource "databricks_schema" "silver" {
#   catalog_name = databricks_catalog.main.name
#   name         = "silver"
#   comment      = "Silver layer schema for processed data"
# }
#
# resource "databricks_schema" "gold" {
#   catalog_name = databricks_catalog.main.name
#   name         = "gold"
#   comment      = "Gold layer schema for analytics data"
# }

# Note: To use Unity Catalog with external locations, you need to:
# 1. Register the IAM role in Databricks (via UI: Settings > Account > Storage credentials)
# 2. Then uncomment and use the resources below

# # Databricks Catalog (Unity Catalog)
# resource "databricks_catalog" "main" {
#   name    = "${var.project_name}_${var.environment}_catalog"
#   comment = "Main catalog for ${var.environment} environment"
#   properties = {
#     purpose = "production"
#   }
#   storage_root = "s3://${aws_s3_bucket.databricks_workspace.bucket}/catalog"
# }
#
# # Storage credential for S3 access
# resource "databricks_storage_credential" "s3_credential" {
#   name = "${var.project_name}_${var.environment}_s3_credential"
#   aws_iam_role {
#     role_arn = aws_iam_role.databricks_s3_access.arn
#   }
#   comment = "Storage credential for S3 access"
# }
#
# # External location for S3 buckets
# resource "databricks_external_location" "bronze" {
#   name            = "${var.project_name}_${var.environment}_bronze_location"
#   url             = "s3://${aws_s3_bucket.bronze.bucket}/"
#   credential_name = databricks_storage_credential.s3_credential.name
#   comment         = "External location for bronze layer data"
# }
#
# resource "databricks_external_location" "silver" {
#   name            = "${var.project_name}_${var.environment}_silver_location"
#   url             = "s3://${aws_s3_bucket.silver.bucket}/"
#   credential_name = databricks_storage_credential.s3_credential.name
#   comment         = "External location for silver layer data"
# }
#
# resource "databricks_external_location" "gold" {
#   name            = "${var.project_name}_${var.environment}_gold_location"
#   url             = "s3://${aws_s3_bucket.gold.bucket}/"
#   credential_name = databricks_storage_credential.s3_credential.name
#   comment         = "External location for gold layer data"
# }

