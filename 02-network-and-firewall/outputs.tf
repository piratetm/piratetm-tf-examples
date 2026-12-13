output "web_ip" {
  value = piratetm_vps.web.ipv4_address
}

output "db_private_ip" {
  value = piratetm_vps.db.private_ipv4
}
