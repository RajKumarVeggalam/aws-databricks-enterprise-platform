# Note: RDS requires VPC and subnet configuration
# Uncomment and configure when you have VPC resources available
# 
# # RDS subnet group
# resource "aws_db_subnet_group" "databricks" {
#   name       = "${var.project_name}-${var.environment}-subnet-group"
#   subnet_ids = [] # Add your subnet IDs here
#
#   tags = {
#     Name        = "${var.project_name}-${var.environment}-subnet-group"
#     Environment = var.environment
#     ManagedBy   = "Terraform"
#   }
# }

# Note: RDS requires VPC and subnet configuration
# Uncomment and configure when you have VPC resources available
#
# # Security group for RDS
# resource "aws_security_group" "rds" {
#   name        = "${var.project_name}-${var.environment}-rds-sg"
#   description = "Security group for RDS instance"
#
#   ingress {
#     description = "PostgreSQL from VPC"
#     from_port   = 5432
#     to_port     = 5432
#     protocol    = "tcp"
#     cidr_blocks = ["10.0.0.0/16"] # Update with your VPC CIDR
#   }
#
#   egress {
#     description = "Allow all outbound"
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#
#   tags = {
#     Name        = "${var.project_name}-${var.environment}-rds-sg"
#     Environment = var.environment
#     ManagedBy   = "Terraform"
#   }
# }
#
# # Random password for RDS
# resource "random_password" "db_password" {
#   length  = 16
#   special = true
# }
#
# # RDS instance (PostgreSQL)
# resource "aws_db_instance" "databricks_metastore" {
#   identifier             = "${var.project_name}-${var.environment}-metastore"
#   engine                 = "postgres"
#   engine_version         = "15.4"
#   instance_class         = var.rds_instance_class
#   allocated_storage      = var.rds_allocated_storage
#   storage_type           = "gp3"
#   db_name                = "databricks_metastore"
#   username               = "databricks_admin"
#   password               = random_password.db_password.result
#   db_subnet_group_name   = aws_db_subnet_group.databricks.name
#   vpc_security_group_ids = [aws_security_group.rds.id]
#   publicly_accessible    = false
#   skip_final_snapshot    = true
#   backup_retention_period = 7
#   backup_window          = "03:00-04:00"
#   maintenance_window     = "mon:04:00-mon:05:00"
#
#   tags = {
#     Name        = "${var.project_name}-${var.environment}-metastore"
#     Environment = var.environment
#     ManagedBy   = "Terraform"
#   }
# }
#
# # Store password in AWS Secrets Manager
# resource "aws_secretsmanager_secret" "rds_password" {
#   name = "${var.project_name}-${var.environment}-rds-password"
#
#   tags = {
#     Name        = "${var.project_name}-${var.environment}-rds-password"
#     Environment = var.environment
#     ManagedBy   = "Terraform"
#   }
# }
#
# resource "aws_secretsmanager_secret_version" "rds_password" {
#   secret_id     = aws_secretsmanager_secret.rds_password.id
#   secret_string = jsonencode({
#     username = aws_db_instance.databricks_metastore.username
#     password = random_password.db_password.result
#     endpoint = aws_db_instance.databricks_metastore.endpoint
#     port     = aws_db_instance.databricks_metastore.port
#   })
# }

