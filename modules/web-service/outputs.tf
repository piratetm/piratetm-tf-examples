output "balancer_ips" {
  description = "Public addresses of the load balancer: point DNS records at them when manage_dns is off."
  value       = piratetm_load_balancer.this.public_ips
}

output "server_ids" {
  description = "Ids of the application servers."
  value       = piratetm_vps.app[*].id
}

output "private_ips" {
  description = "Private addresses of the application servers."
  value       = piratetm_vps.app[*].private_ipv4
}
