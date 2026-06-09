variable "bucket_domain_name" {
  type        = string
  description = "Region of S3"
  default = "us-east-1"
}

variable "bucket_id" {
  type        = string
  description = "ID Bucketu S3"
  default = "part3kdyga"
}

variable "tags" {
  type = map(string)
  description = "Additional tag"
  default = {}
}

variable "web_acl_arn" {
  type = string
  description = "ARN of WAF"
  default = null
}

variable "logging_bucket" {
  type = string
  description = "ID Bucketu S3"
  default = "staticpart3logging"
}