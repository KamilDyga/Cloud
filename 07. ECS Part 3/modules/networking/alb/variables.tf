variable "vpc_id" {
    type        = string
    description = "IP of VPC"
    default = ""
}

variable "public_subnets" {
  type = list(string)
}

variable "cidr_block" {
    type = string
    description = "range of IP"
    default = "0.0.0.0/0"
}