output "vpc_id" {
  description = "VPC identifier."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs (ALB, NAT)."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet IDs (ECS tasks, RDS)."
  value       = aws_subnet.private[*].id
}

output "rds_endpoint" {
  description = "PostgreSQL connection endpoint."
  value       = aws_db_instance.main.address
}

output "rds_port" {
  description = "PostgreSQL port."
  value       = aws_db_instance.main.port
}

output "documents_bucket_name" {
  description = "S3 bucket for ingested document blobs."
  value       = aws_s3_bucket.documents.id
}

output "sqs_queue_urls" {
  description = "Primary pipeline queue URLs."
  value = {
    ingest    = aws_sqs_queue.ingest.url
    process   = aws_sqs_queue.process.url
    extract   = aws_sqs_queue.extract.url
    reconcile = aws_sqs_queue.reconcile.url
  }
}

output "sqs_dlq_urls" {
  description = "Dead-letter queue URLs."
  value = {
    ingest    = aws_sqs_queue.ingest_dlq.url
    process   = aws_sqs_queue.process_dlq.url
    extract   = aws_sqs_queue.extract_dlq.url
    reconcile = aws_sqs_queue.reconcile_dlq.url
  }
}

output "ecs_cluster_name" {
  description = "ECS Fargate cluster name."
  value       = aws_ecs_cluster.main.name
}

output "ecs_service_names" {
  description = "ECS service stub names."
  value = {
    api       = aws_ecs_service.api.name
    worker    = aws_ecs_service.worker.name
    ingestion = aws_ecs_service.ingestion.name
    agent     = aws_ecs_service.agent.name
  }
}

output "alb_dns_name" {
  description = "ALB DNS name (null when enable_alb=false)."
  value       = var.enable_alb ? aws_lb.main[0].dns_name : null
}

output "cloudwatch_log_groups" {
  description = "Log group names for ECS services."
  value = {
    api       = aws_cloudwatch_log_group.api.name
    worker    = aws_cloudwatch_log_group.worker.name
    ingestion = aws_cloudwatch_log_group.ingestion.name
    agent     = aws_cloudwatch_log_group.agent.name
  }
}
