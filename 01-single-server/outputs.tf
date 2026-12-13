output "ip" {
  description = "Public IPv4 address of the server."
  value       = piratetm_vps.server.ipv4_address
}

output "ssh" {
  description = "How to log in."
  value       = "ssh root@${piratetm_vps.server.ipv4_address}"
}

output "monthly_price" {
  description = "Price of the tariff for 30 days, in minor units (cents) of the currency."
  value       = "${data.piratetm_tariff.small.monthly_minor} ${data.piratetm_tariff.small.currency}"
}
