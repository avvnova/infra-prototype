output "name_servers" {
  description = "Set these at your registrar so the domain resolves through Route 53."
  value       = module.zone.name_servers
}

output "bucket_name" {
  description = "Bucket to sync site files into."
  value       = module.site.bucket_name
}

output "site_url" {
  description = "Public URL of the site."
  value       = module.site.url
}

output "website_endpoint" {
  description = "Raw S3 website endpoint for testing before DNS propagates."
  value       = module.site.website_endpoint
}

output "db_endpoint" {
  description = "Database endpoint, or null when enable_database = false."
  value       = try(module.database[0].endpoint, null)
}

output "db_secret_arn" {
  description = "Secrets Manager ARN for the DB master credentials."
  value       = try(module.database[0].master_user_secret_arn, null)
}
