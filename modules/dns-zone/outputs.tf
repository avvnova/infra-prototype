output "zone_id" {
  description = "Route 53 hosted zone ID. Pass this to modules that create records."
  value       = aws_route53_zone.this.zone_id
}

output "zone_name" {
  description = "Domain name of the hosted zone."
  value       = aws_route53_zone.this.name
}

output "name_servers" {
  description = "Name servers to set at your domain registrar."
  value       = aws_route53_zone.this.name_servers
}
