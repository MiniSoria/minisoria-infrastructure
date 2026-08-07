# Mini Soria — Terraform (Phase 17)

Educational AWS-shaped infrastructure as code for the Mini Soria pipeline.

> **This is an independent educational project inspired by challenges in AI-native financial research. It is not affiliated with or a reproduction of Soria.**

This Terraform stack is **not production-hardened**. It demonstrates how a financial research pipeline might map onto AWS primitives. Do not deploy with default passwords or placeholder images without review.

## What it creates

| Module | Resources |
|--------|-----------|
| `vpc.tf` | VPC, 2 public + 2 private subnets, IGW, NAT (single NAT default), route tables |
| `security_groups.tf` | ALB, ECS tasks, RDS security groups (least privilege) |
| `rds.tf` | PostgreSQL 16 RDS (`db.t4g.micro` default) in private subnets |
| `sqs.tf` | `minisoria-ingest`, `-process`, `-extract`, `-reconcile` + DLQs with redrive |
| `s3.tf` | Encrypted, versioned documents bucket |
| `ecs.tf` | Fargate cluster + task definition/service stubs for api, worker, ingestion, agent |
| `iam.tf` | ECS execution + task roles (SQS, S3 bucket, CloudWatch logs only) |
| `cloudwatch.tf` | Log groups per service |
| `alb.tf` | Optional ALB stub with API + agent target groups |

## Prerequisites

- Terraform >= 1.5
- AWS credentials with permission to create the above resources
- **No real secrets in git** — copy `environments/dev/terraform.tfvars.example` to a local `terraform.tfvars` and set `db_password`

## Quick start

```bash
cd infrastructure/terraform
cp environments/dev/terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars — set db_password and container image URIs

terraform init
terraform plan
terraform apply
```

## Cost notes (educational defaults)

- **Single NAT gateway** — saves ~$32/mo vs one NAT per AZ; acceptable for dev demos
- **db.t4g.micro** — free-tier eligible in some accounts; still incurs storage/backup costs
- **Fargate tasks** — placeholder nginx images; replace with real ECR images before load testing

## Wiring real containers

1. Build images from `infrastructure/docker/Dockerfile.*` (context = repo root)
2. Push to ECR
3. Set `container_image_*` variables in `terraform.tfvars`
4. Run database migrations against RDS (from a bastion or one-off ECS task)
5. Apply pgvector extension via migration `001_extensions.sql`

## Outputs

After apply, inspect:

```bash
terraform output rds_endpoint
terraform output sqs_queue_urls
terraform output documents_bucket_name
terraform output alb_dns_name
```

## Local development

Local development uses Docker Compose + LocalStack + MinIO — **no AWS credentials required**. See [`../README.md`](../README.md).

## Limitations

See [`../../docs/limitations.md`](../../docs/limitations.md). This stack omits WAF, Secrets Manager integration, VPC endpoints, multi-AZ RDS, autoscaling policies, and CDN for the web frontend.
