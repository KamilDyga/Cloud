output "vpc_id" {
  description = "vpc"
  value       = module.vpc.vpc_id
}

output "private_subnets" {
  description = "list of nodes"
  value       = module.vpc.private_subnets
}