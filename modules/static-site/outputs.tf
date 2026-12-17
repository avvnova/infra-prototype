output "bucket_name" {
  description = "Name of the site bucket. Upload content with: aws s3 sync ./public s3://<bucket_name>"
  value       = aws_s3_bucket.site.id
}

output "bucket_arn" {
  description = "ARN of the site bucket."
  value       = aws_s3_bucket.site.arn
}

output "website_endpoint" {
  description = "Raw S3 website endpoint (useful for testing before DNS propagates)."
  value       = aws_s3_bucket_website_configuration.site.website_endpoint
}

output "url" {
  description = "Public URL of the site (HTTP only; see README for HTTPS)."
  value       = "http://${var.domain_name}"
}
