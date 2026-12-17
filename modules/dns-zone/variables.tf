variable "domain_name" {
  description = "Apex domain for the hosted zone, e.g. example.com."
  type        = string

  validation {
    condition     = can(regex("^([a-z0-9]([a-z0-9-]*[a-z0-9])?\\.)+[a-z]{2,}$", var.domain_name))
    error_message = "domain_name must be a lowercase fully qualified domain name without a trailing dot."
  }
}

variable "comment" {
  description = "Comment stored on the hosted zone."
  type        = string
  default     = "Managed by Terraform (infra-prototype)"
}

variable "force_destroy" {
  description = "Delete all records in the zone on destroy. Keep false outside of throwaway environments."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to the hosted zone."
  type        = map(string)
  default     = {}
}
