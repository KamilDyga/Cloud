variable "project_name" {
  type        = string
  description = "name of application"
  default     = "task15"
}

variable "aws_region" {
  type        = string
  description = "region"
  default     = "us-east-1"
}

variable "vpc_name" {
  type        = string
  description = "vpc"
  default     = "vpc"
}