# Databricks Job for data pipeline (using serverless compute)
resource "databricks_job" "bronze_to_silver" {
  name = "${var.project_name}-${var.environment}-bronze-to-silver"

  task {
    task_key = "bronze_to_silver_task"
    
    notebook_task {
      notebook_path = "/Workspace/Shared/bronze_to_silver"
    }
  }

  email_notifications {
    on_success = []
    on_failure = []
  }

  schedule {
    quartz_cron_expression = "0 0 2 * * ?" # Daily at 2 AM
    timezone_id            = "UTC"
  }

  max_concurrent_runs = 1
  timeout_seconds     = 3600
}

resource "databricks_job" "silver_to_gold" {
  name = "${var.project_name}-${var.environment}-silver-to-gold"

  task {
    task_key = "silver_to_gold_task"
    
    notebook_task {
      notebook_path = "/Workspace/Shared/silver_to_gold"
    }
  }

  email_notifications {
    on_success = []
    on_failure = []
  }

  schedule {
    quartz_cron_expression = "0 0 3 * * ?" # Daily at 3 AM
    timezone_id            = "UTC"
  }

  max_concurrent_runs = 1
  timeout_seconds     = 3600
}

