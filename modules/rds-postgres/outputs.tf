output "address" {
  description = "Hostname of the instance."
  value       = aws_db_instance.this.address
}

output "port" {
  description = "Port the instance listens on."
  value       = aws_db_instance.this.port
}

output "endpoint" {
  description = "host:port connection endpoint."
  value       = aws_db_instance.this.endpoint
}

output "db_name" {
  description = "Name of the initial database."
  value       = aws_db_instance.this.db_name
}

output "security_group_id" {
  description = "Security group attached to the instance. Add ingress rules here from other stacks if needed."
  value       = aws_security_group.this.id
}

output "master_user_secret_arn" {
  description = "Secrets Manager ARN holding the generated master credentials."
  value       = try(aws_db_instance.this.master_user_secret[0].secret_arn, null)
}
