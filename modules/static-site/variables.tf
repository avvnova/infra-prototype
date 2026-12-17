variable "domain_name" {
  description = "Domain the site is served on. Also used as the bucket name, which S3 website alias records require."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.domain_name))
    error_message = "domain_name must be 3-63 lowercase characters (letters, digits, dots, hyphens) to be a valid bucket name."
  }
}

variable "zone_id" {
  description = "Route 53 hosted zone ID the alias record is created in."
  type        = string
}

variable "index_document" {
  description = "Object served for directory requests."
  type        = string
  default     = "index.html"
}

variable "error_document" {
  description = "Object served for 4xx errors."
  type        = string
  default     = "404.html"
}

variable "enable_versioning" {
  description = "Enable S3 object versioning so overwritten site files can be recovered."
  type        = bool
  default     = true
}

variable "force_destroy" {
  description = "Allow terraform destroy to delete a non-empty bucket."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to the bucket."
  type        = map(string)
  default     = {}
}
