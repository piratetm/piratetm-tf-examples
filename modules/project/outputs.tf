output "project_id" {
  description = "Id of the project: pass it to every module of the environment."
  value       = piratetm_project.this.id
}

output "location" {
  description = "Location id the environment works in."
  value       = data.piratetm_location.this.id
}

output "country" {
  description = "Country of the location."
  value       = data.piratetm_location.this.country
}

output "network_id" {
  description = "Private network of the application."
  value       = piratetm_network.app.id
}

output "ssh_key_ids" {
  description = "Ids of the SSH keys."
  value       = [for k in piratetm_ssh_key.this : k.id]
}

output "admin_list_id" {
  description = "Access list of the admin addresses."
  value       = piratetm_access_list.admins.id
}
