output "endpoint" {
  value = piratetm_vpn_server.office.endpoint
}

output "device_addresses" {
  value = { for k, c in piratetm_vpn_client.device : k => c.address }
}
