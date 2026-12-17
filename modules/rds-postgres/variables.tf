variable "identifier" {
  description = "Unique name for the DB instance and related resources."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,62}$", var.identifier)) && !endswith(var.identifier, "-") && !strcontains(var.identifier, "--")
    error_message = "identifier must start with a letter, contain only lowercase letters, digits, and single hyphens, and be at most 63 characters."
  }
}

variable "vpc_id" {
  description = "VPC the database security group is created in."
  type        = string
}

variable "subnet_ids" {
  description = "Subnets for the DB subnet group. Must span at least two availability zones."
  type        = list(string)

  validation {
    condition     = length(var.subnet_ids) >= 2
    error_message = "RDS requires at least two subnets in different availability zones."
  }
}

variable "engine_version" {
  description = "PostgreSQL major (e.g. \"16\") or major.minor version."
  type        = string
  default     = "16"
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t4g.micro"
}

variable "allocated_storage" {
  description = "Initial storage in GiB."
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Upper limit for storage autoscaling in GiB. 0 disables autoscaling."
  type        = number
  default     = 0
}

variable "db_name" {
  description = "Name of the initial database."
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9_]{0,62}$", var.db_name))
    error_message = "db_name must start with a letter and contain only letters, digits, and underscores."
  }
}

variable "username" {
  description = "Master username. The password is generated and stored in Secrets Manager by RDS."
  type        = string
  default     = "app_admin"
}

variable "allowed_cidr_blocks" {
  description = "IPv4 CIDR blocks allowed to connect on 5432."
  type        = list(string)
  default     = []
}

variable "allowed_security_group_ids" {
  description = "Security groups allowed to connect on 5432 (e.g. an app's ECS service SG). Values must be known at plan time."
  type        = list(string)
  default     = []
}

variable "multi_az" {
  description = "Run a standby replica in a second AZ."
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Days of automated backups to keep (0 disables backups)."
  type        = number
  default     = 7
}

variable "deletion_protection" {
  description = "Block deletion of the instance. Set false to tear down throwaway environments."
  type        = bool
  default     = true
}

variable "skip_final_snapshot" {
  description = "Skip the final snapshot on destroy."
  type        = bool
  default     = false
}

variable "apply_immediately" {
  description = "Apply modifications now instead of in the next maintenance window."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
