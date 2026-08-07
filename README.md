# minisoria-infrastructure

Docker Compose + Terraform for Mini Soria.

> Educational project. Not affiliated with or a reproduction of Soria. Local stack needs **no AWS credentials**.

## Local development

```bash
make dev          # full stack: postgres, localstack, minio, api, worker, ingestion, agent, web
make postgres     # infra only
make test
make lint
make clean
```

Host-native iteration:

```bash
make postgres
make api-run      # :8083
make worker-run
make agent-run    # :8084
make web-run      # :3003
```

Compose file: `docker/docker-compose.yml`  
Dockerfiles: `docker/Dockerfile.{api,worker,ingestion,agent,web}` (build context = repo root)

## Ports

| Service | Port |
|---------|------|
| API | 8083 |
| Web | 3003 |
| Agent | 8084 |
| Postgres | 5435 |
| LocalStack | 4569 |
| MinIO | 9002 / 9003 |

## Terraform (AWS)

See [`terraform/README.md`](./terraform/README.md) for Phase 17 educational IaC (VPC, RDS, SQS+DLQ, S3, ECS Fargate, IAM, CloudWatch, ALB).

```bash
cd terraform
cp environments/dev/terraform.tfvars.example terraform.tfvars
terraform init && terraform plan
```

## Demo

Full walkthrough: [`../docs/demo.md`](../docs/demo.md)
