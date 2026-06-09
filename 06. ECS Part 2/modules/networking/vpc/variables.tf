variable "vpc_cidr" {
    type        = string
    description = "IP address pool"
    default = "10.0.0.0/16"
}

variable "cidr_block" {
    type = string
    description = "range of IP"
    default = "0.0.0.0/0"
}

