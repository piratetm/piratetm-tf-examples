output "cluster_id" {
  value = piratetm_database_cluster.this.id
}

output "host" {
  description = "Address of the primary (read-write) endpoint."
  value       = try(local.primary.hosts[0], null)
}

output "port" {
  value = try(local.primary.port, null)
}

output "database" {
  value = var.database
}

output "username" {
  value = data.piratetm_database_credentials.this.owner_username
}

output "password" {
  value     = data.piratetm_database_credentials.this.owner_password
  sensitive = true
}

output "url" {
  description = "Connection URL of the owner role."
  value = format("postgresql://%s:%s@%s:%s/%s?sslmode=require",
    data.piratetm_database_credentials.this.owner_username, data.piratetm_database_credentials.this.owner_password,
  try(local.primary.hosts[0], ""), try(local.primary.port, ""), var.database)
  sensitive = true
}
