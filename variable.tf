variable "domain_name" {
  type        = string
  description = "Your_domain_name."
}

variable "region" {
  default     = "us-east-1"
  description = "Region for ACM (must be us-east-1 for CloudFront)"
}