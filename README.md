# minisoria-infrastructure

Docker Compose (local, no AWS credentials) + Terraform (AWS-shaped deploy).

**Status:** scaffold — Compose in Phase 3 wiring; Terraform in Phase 17.

## Planned make targets

```bash
make dev       # bring up full local stack
make test      # run service tests
make lint      # lint Go + frontend
make seed      # apply database seeds
make migrate   # apply migrations
make clean     # tear down volumes
```

## Local services (planned ports)

| Service | Port |
|---------|------|
| postgres (pgvector) | 5435 |
| localstack | 4569 |
| minio | 9002 / console 9003 |
| api | 8083 |
| agent | 8084 |
| web | 3003 |
