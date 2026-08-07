locals {
  queue_names = {
    ingest    = "${var.project_name}-ingest"
    process   = "${var.project_name}-process"
    extract   = "${var.project_name}-extract"
    reconcile = "${var.project_name}-reconcile"
  }

  dlq_names = {
    ingest    = "${var.project_name}-ingest-dlq"
    process   = "${var.project_name}-process-dlq"
    extract   = "${var.project_name}-extract-dlq"
    reconcile = "${var.project_name}-reconcile-dlq"
  }

  redrive_max_receive_count = 5
}

resource "aws_sqs_queue" "ingest_dlq" {
  name                      = local.dlq_names.ingest
  message_retention_seconds = 1209600 # 14 days

  tags = { Queue = "ingest-dlq" }
}

resource "aws_sqs_queue" "process_dlq" {
  name                      = local.dlq_names.process
  message_retention_seconds = 1209600

  tags = { Queue = "process-dlq" }
}

resource "aws_sqs_queue" "extract_dlq" {
  name                      = local.dlq_names.extract
  message_retention_seconds = 1209600

  tags = { Queue = "extract-dlq" }
}

resource "aws_sqs_queue" "reconcile_dlq" {
  name                      = local.dlq_names.reconcile
  message_retention_seconds = 1209600

  tags = { Queue = "reconcile-dlq" }
}

resource "aws_sqs_queue" "ingest" {
  name                       = local.queue_names.ingest
  visibility_timeout_seconds = 300
  receive_wait_time_seconds  = 10

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.ingest_dlq.arn
    maxReceiveCount     = local.redrive_max_receive_count
  })

  tags = { Queue = "ingest" }
}

resource "aws_sqs_queue" "process" {
  name                       = local.queue_names.process
  visibility_timeout_seconds = 600
  receive_wait_time_seconds  = 10

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.process_dlq.arn
    maxReceiveCount     = local.redrive_max_receive_count
  })

  tags = { Queue = "process" }
}

resource "aws_sqs_queue" "extract" {
  name                       = local.queue_names.extract
  visibility_timeout_seconds = 600
  receive_wait_time_seconds  = 10

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.extract_dlq.arn
    maxReceiveCount     = local.redrive_max_receive_count
  })

  tags = { Queue = "extract" }
}

resource "aws_sqs_queue" "reconcile" {
  name                       = local.queue_names.reconcile
  visibility_timeout_seconds = 300
  receive_wait_time_seconds  = 10

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.reconcile_dlq.arn
    maxReceiveCount     = local.redrive_max_receive_count
  })

  tags = { Queue = "reconcile" }
}
