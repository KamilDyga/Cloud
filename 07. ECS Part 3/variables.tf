variable "vpc_cidr" {
  type        = string
  description = "IP"
  default = "10.0.0.0/16"
}

variable "cidr_block" {
  type        = string
  description = "cidr"
  default = "0.0.0.0/0"
}

variable "aws_region" {
  type    = string
  description = "to deploy services"
  default = "us-east-1"
}

variable "aws_profile" {
  type    = string
  description = "AWS CLI"
  default = "default"
}