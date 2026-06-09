variable "project_name" {
  type    = string
  description = "name of application"
  default = "task15"
}

variable "vpc_name" {
  type        = string
  description = "vpc"
  default     = "vpc"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR"
  default     = "10.0.0.0/16"
}

variable "az" {
  type        = list(string)
  description = "Availability zones"
  default     = ["us-east-1a", "us-east-1b"]
}

variable "private_subnets" {
  type        = list(string)
  description = "list of nodes"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_subnets" {
  type        = list(string)
  description = "list of Load Balecers"
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}