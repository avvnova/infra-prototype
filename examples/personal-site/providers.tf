provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "infra-prototype"
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
