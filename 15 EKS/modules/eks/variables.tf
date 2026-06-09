variable "project_name" {
  type    = string
  description = "name of application"
  default = "task15"
}

variable "vpc_id" {
  type        = string
  description = "eks cluster"
  default     = ""
}

variable "private_subnets" {
  type        = list(string)
  description = "list nodes"
  default     = []
}

variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
  default     = "task15-cluster"
}

variable "cluster_endpoint_public_access" {
  type        = bool
  description = "Enable public access to cluster endpoint"
  default     = true
}