resource "aws_cloudwatch_log_group" "api" {
  name              = "/ecs/${var.project_name}/${var.environment}/api"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "worker" {
  name              = "/ecs/${var.project_name}/${var.environment}/worker"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "ingestion" {
  name              = "/ecs/${var.project_name}/${var.environment}/ingestion"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "agent" {
  name              = "/ecs/${var.project_name}/${var.environment}/agent"
  retention_in_days = 14
}
