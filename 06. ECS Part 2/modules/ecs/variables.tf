variable "repository_url" {
    type        = string
    description = "url repo ECR"
}

variable "vpc_id" {
    type        = string
    description = "IP of VPC"
}

variable "alb_sg_id" {
  type        = string
  description = "ID Security Group of Load Balancer"
}

variable "private_subnets" {
    type = list(string)
    description = "ID Security Group of Load Balancer"
}

variable "target_group_arn" {
    type = string
    description = "ard id"
}

variable "project_name" {
  type    = string
  description = "name of application"
  default = "hello-world"
}

variable "project_task" {
  type = string
  description = "numer of task"
  default = "task6"
}