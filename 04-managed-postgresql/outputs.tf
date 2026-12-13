output "primary_endpoint" {
  description = "Host and port of the primary (read-write)."
  value       = "${local.primary.hosts[0]}:${local.primary.port}"
}

output "endpoints" {
  value = piratetm_database_cluster.main.endpoints
}

output "owner_password" {
  value     = data.piratetm_database_credentials.main.owner_password
  sensitive = true
}
