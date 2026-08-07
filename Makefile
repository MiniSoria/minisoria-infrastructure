# Mini Soria infrastructure helpers
.PHONY: help dev postgres deps migrate seed test lint clean api-run worker-run agent-run web-run ingestion-run

ROOT := $(abspath ..)
COMPOSE := docker compose -f docker/docker-compose.yml
DB_URL ?= postgres://minisoria:minisoria@localhost:5435/minisoria?sslmode=disable
LOCALSTACK := http://localhost:4569
MINIO := http://localhost:9002
QUEUE_BASE := $(LOCALSTACK)/000000000000

help:
	@echo "Mini Soria local targets"
	@echo "  make dev            — full stack via Docker Compose (build + up)"
	@echo "  make postgres       — infra only: Postgres + LocalStack + MinIO"
	@echo "  make test           — run Go test suites"
	@echo "  make lint           — go vet across services"
	@echo "  make seed           — re-apply demo seed SQL"
	@echo "  make migrate        — note: fresh volumes auto-migrate via initdb"
	@echo "  make clean          — tear down compose volumes"
	@echo "  make api-run        — API on :8083 (host, inline ingest)"
	@echo "  make worker-run     — worker consumer (host)"
	@echo "  make agent-run      — agent on :8084 (host)"
	@echo "  make web-run        — Vite dev server on :3003 (host)"
	@echo "  make ingestion-run  — async ingestion consumer (host)"

dev:
	chmod +x docker/scripts/init-localstack.sh
	$(COMPOSE) up --build -d

postgres deps:
	chmod +x docker/scripts/init-localstack.sh
	$(COMPOSE) up -d postgres localstack minio minio-init

migrate:
	@echo "Fresh volumes apply migrations via docker-entrypoint-initdb.d"
	@echo "To re-run: make clean && make postgres"

seed:
	$(COMPOSE) exec -T postgres psql -U minisoria -d minisoria -v ON_ERROR_STOP=1 < ../database/seeds/001_companies.sql || true
	$(COMPOSE) exec -T postgres psql -U minisoria -d minisoria -v ON_ERROR_STOP=1 < ../database/seeds/003_demo_facts.sql || true

test:
	cd $(ROOT)/shared && go test ./...
	cd $(ROOT)/ingestion && go test ./...
	cd $(ROOT)/api && go test ./...
	cd $(ROOT)/worker && go test ./...
	cd $(ROOT)/agent && go test ./...

lint:
	cd $(ROOT)/shared && go vet ./...
	cd $(ROOT)/ingestion && go vet ./...
	cd $(ROOT)/api && go vet ./...
	cd $(ROOT)/worker && go vet ./...
	cd $(ROOT)/agent && go vet ./...

api-run:
	cd $(ROOT)/api && \
	  DATABASE_URL='$(DB_URL)' HTTP_ADDR=':8083' AUTH_ALLOW_MISSING=true \
	  INGEST_MODE=inline OBJECT_STORE=memory AGENT_URL='http://localhost:8084' \
	  go run ./cmd/api

worker-run:
	cd $(ROOT)/worker && \
	  DATABASE_URL='$(DB_URL)' OBJECT_STORE=s3 S3_ENDPOINT='$(MINIO)' S3_BUCKET=minisoria \
	  SQS_PROCESS_QUEUE_URL='$(QUEUE_BASE)/minisoria-process' \
	  SQS_EXTRACT_QUEUE_URL='$(QUEUE_BASE)/minisoria-extract' \
	  SQS_RECONCILE_QUEUE_URL='$(QUEUE_BASE)/minisoria-reconcile' \
	  AWS_ENDPOINT_URL='$(LOCALSTACK)' USE_MOCK_LLM=true \
	  go run ./cmd/worker

agent-run:
	cd $(ROOT)/agent && \
	  HTTP_ADDR=':8084' API_BASE_URL='http://localhost:8083' \
	  go run ./cmd/agent

web-run:
	cd $(ROOT)/web && npm run dev

ingestion-run:
	cd $(ROOT)/ingestion && \
	  DATABASE_URL='$(DB_URL)' OBJECT_STORE=s3 S3_ENDPOINT='$(MINIO)' S3_BUCKET=minisoria \
	  SQS_INGEST_QUEUE_URL='$(QUEUE_BASE)/minisoria-ingest' \
	  SQS_PROCESS_QUEUE_URL='$(QUEUE_BASE)/minisoria-process' \
	  AWS_ENDPOINT_URL='$(LOCALSTACK)' \
	  go run ./cmd/ingestion

clean:
	$(COMPOSE) down -v
