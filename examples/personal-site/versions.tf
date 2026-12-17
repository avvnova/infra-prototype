terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Local state is fine while experimenting. When this becomes long-lived,
  # move state to S3 (bucket created by hand or a separate bootstrap stack):
  #
  # backend "s3" {
  #   bucket       = "<your-state-bucket>"
  #   key          = "infra-prototype/personal-site/terraform.tfstate"
  #   region       = "us-east-1"
  #   use_lockfile = true
  # }
}
