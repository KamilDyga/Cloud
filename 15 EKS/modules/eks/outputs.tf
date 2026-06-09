output "cluster_name" {
  description = "cluster in EKS"
  value       = module.eks_cluster.cluster_name
}

output "cluster_endpoint" {
  description = "Endpoint"
  value       = module.eks_cluster.cluster_endpoint
}