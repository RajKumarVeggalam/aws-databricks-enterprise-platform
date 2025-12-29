# IAM role for Databricks to access S3
resource "aws_iam_role" "databricks_s3_access" {
  name = "${var.project_name}-${var.environment}-databricks-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::414351767826:root" # Databricks AWS account ID
        }
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-${var.environment}-databricks-s3-role"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# IAM policy for S3 access
resource "aws_iam_policy" "databricks_s3_policy" {
  name        = "${var.project_name}-${var.environment}-databricks-s3-policy"
  description = "Policy for Databricks to access S3 buckets"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.bronze.arn,
          "${aws_s3_bucket.bronze.arn}/*",
          aws_s3_bucket.silver.arn,
          "${aws_s3_bucket.silver.arn}/*",
          aws_s3_bucket.gold.arn,
          "${aws_s3_bucket.gold.arn}/*",
          aws_s3_bucket.databricks_workspace.arn,
          "${aws_s3_bucket.databricks_workspace.arn}/*"
        ]
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-${var.environment}-databricks-s3-policy"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Attach policy to role
resource "aws_iam_role_policy_attachment" "databricks_s3_policy_attachment" {
  role       = aws_iam_role.databricks_s3_access.name
  policy_arn = aws_iam_policy.databricks_s3_policy.arn
}

# IAM role for RDS access (if needed)
resource "aws_iam_role" "databricks_rds_access" {
  name = "${var.project_name}-${var.environment}-databricks-rds-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::414351767826:root" # Databricks AWS account ID
        }
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-${var.environment}-databricks-rds-role"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# IAM policy for RDS access
resource "aws_iam_policy" "databricks_rds_policy" {
  name        = "${var.project_name}-${var.environment}-databricks-rds-policy"
  description = "Policy for Databricks to access RDS"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "rds:DescribeDBInstances",
          "rds:DescribeDBClusters"
        ]
        Resource = "*"
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-${var.environment}-databricks-rds-policy"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Attach RDS policy to role
resource "aws_iam_role_policy_attachment" "databricks_rds_policy_attachment" {
  role       = aws_iam_role.databricks_rds_access.name
  policy_arn = aws_iam_policy.databricks_rds_policy.arn
}

