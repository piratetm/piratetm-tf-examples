output "project_id" {
  value = module.project.project_id
}

output "balancer_ips" {
  description = "Point the host names at these addresses (or let the route publish them in a zone of the project)."
  value       = module.web.balancer_ips
}

output "database_host" {
  value = module.database.host
}

output "kubernetes_api" {
  value = module.kubernetes.api_url
}

output "kubeconfig" {
  value     = module.kubernetes.kubeconfig
  sensitive = true
}
