output "name_servers" {
  description = "Point the domain's delegation at these name servers at your registrar."
  value       = piratetm_dns_zone.main.nameservers
}

output "addresses" {
  value = piratetm_vps.web.public_ipv4
}
