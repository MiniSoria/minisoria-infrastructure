provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "minisoria"
      Environment = var.environment
      ManagedBy   = "terraform"
      Purpose     = "educational"
    }
  }
}
