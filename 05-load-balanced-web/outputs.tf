output "balancer_ips" {
  value = piratetm_load_balancer.edge.public_ips
}

output "url" {
  value = "https://www.${var.domain}"
}
