#!/bin/sh
# Create Mini Soria SQS queues + DLQs in LocalStack.
set -e
awslocal sqs create-queue --queue-name minisoria-ingest
awslocal sqs create-queue --queue-name minisoria-ingest-dlq
awslocal sqs create-queue --queue-name minisoria-process
awslocal sqs create-queue --queue-name minisoria-process-dlq
awslocal sqs create-queue --queue-name minisoria-extract
awslocal sqs create-queue --queue-name minisoria-extract-dlq
awslocal sqs create-queue --queue-name minisoria-reconcile
awslocal sqs create-queue --queue-name minisoria-reconcile-dlq
awslocal sqs create-queue --queue-name minisoria-notify
echo "minisoria queues ready"
