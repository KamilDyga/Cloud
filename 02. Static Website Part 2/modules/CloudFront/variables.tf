variable "bucket_domain_name" {
  type        = string
  description = "Region of S3"
  default = "us-east-1"
}

variable "bucket_id" {
  type        = string
  description = "ID Bucketu S3"
  default = "part2kdyga"
}

variable "tags" {
  type = map(string)
  description = "Additional tag"
  default = {}
}