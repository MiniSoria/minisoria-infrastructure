variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment label (dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Short project name used in resource naming."
  type        = string
  default     = "minisoria"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "availability_zones" {
  description = "AZs to spread subnets across."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "single_nat_gateway" {
  description = "Use one NAT gateway for cost savings (educational default)."
  type        = bool
  default     = true
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t4g.micro"
}

variable "db_name" {
  description = "PostgreSQL database name."
  type        = string
  default     = "minisoria"
}

variable "db_username" {
  description = "RDS master username (use Secrets Manager in production)."
  type        = string
  default     = "minisoria_admin"
}

variable "db_password" {
  description = "RDS master password placeholder — override via tfvars, never commit real values."
  type        = string
  sensitive   = true
  default     = "CHANGE_ME_IN_TFVARS"
}

variable "documents_bucket_force_destroy" {
  description = "Allow Terraform to empty/delete the documents bucket on destroy."
  type        = bool
  default     = true
}

variable "enable_alb" {
  description = "Create an Application Load Balancer stub for the API service."
  type        = bool
  default     = true
}

variable "ecs_desired_count" {
  description = "Desired task count per ECS service stub."
  type        = number
  default     = 1
}

variable "container_image_api" {
  description = "ECR/image URI for the API task definition placeholder."
  type        = string
  default     = "public.ecr.aws/docker/library/nginx:alpine"
}

variable "container_image_worker" {
  description = "ECR/image URI for the worker task definition placeholder."
  type        = string
  default     = "public.ecr.aws/docker/library/nginx:alpine"
}

variable "container_image_ingestion" {
  description = "ECR/image URI for the ingestion task definition placeholder."
  type        = string
  default     = "public.ecr.aws/docker/library/nginx:alpine"
}

variable "container_image_agent" {
  description = "ECR/image URI for the agent task definition placeholder."
  type        = string
  default     = "public.ecr.aws/docker/library/nginx:alpine"
}
