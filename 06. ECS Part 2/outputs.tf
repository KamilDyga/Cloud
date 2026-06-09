output "application_url" {
  description = "URL applicaton"
  value       = module.alb.alb_dns_name
}