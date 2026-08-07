# Mini Soria — educational AWS-shaped IaC (Phase 17)
# Not production-hardened. No real secrets. Not affiliated with Soria.

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment and configure for remote state in a real deployment:
  # backend "s3" {
  #   bucket = "minisoria-terraform-state"
  #   key    = "dev/terraform.tfstate"
  #   region = "us-east-1"
  # }
}
