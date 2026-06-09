variable "project_name" {
  type        = string
  description = "name of application"
  default     = "task15"
}

variable "aws_region" {
  type        = string
  description = "region"
  default     = "eu-central-1"
}

variable "bucket_name" {
  type        = string
  description = "bucket in default region"
  default     = "bucket"
}

variable "dynamodb_table_name" {
  type        = string
  description = "to save locks"
  default     = "terraform-state-lock"
}

variable "tags" {
  type        = map(string)
  description = "tag"
  default = {
    project = "static-website"
  }
}