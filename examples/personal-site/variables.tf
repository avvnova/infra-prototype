variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Short environment name used in resource names and tags."
  type        = string
  default     = "dev"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,9}$", var.environment))
    error_message = "environment must be 2-10 lowercase alphanumeric characters starting with a letter."
  }
}

variable "domain_name" {
  description = "Domain to host the site on. You must own it."
  type        = string
}

variable "enable_database" {
  description = "Create the RDS PostgreSQL instance. Off by default because it costs money while running."
  type        = bool
  default     = false
}

variable "db_allowed_cidr_blocks" {
  description = "CIDRs allowed to reach the database on 5432."
  type        = list(string)
  default     = []
}
