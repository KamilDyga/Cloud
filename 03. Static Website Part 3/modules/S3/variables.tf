variable "bucket_name" {
  type        = string
  description = "Name of hosting bucket"
  default     = "part2kdyga"
}

variable "cloudfront_arn" {
  type = string
  description = "ID distribution"
  default = "TO FULLFILL"
}

variable "tags" {
  type = map(string)
  description = "Additional tag"
  default = {}
}