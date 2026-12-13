# A WireGuard server into the project's private network with two hubs (each
# with its own public address: one takes over when the other fails), and a
# configuration file per device.

data "piratetm_location" "here" {
  country = var.country
}

data "piratetm_tariff" "vpn" {
  service  = "vpn"
  location = data.piratetm_location.here.id
}

resource "piratetm_vpn_server" "office" {
  name        = "office"
  tariff_id   = data.piratetm_tariff.vpn.id
  location    = data.piratetm_location.here.id
  protocol    = "wireguard"
  hubs        = 2
  dns_servers = ["1.1.1.1", "9.9.9.9"]
}

resource "piratetm_vpn_client" "device" {
  for_each = var.devices

  server_id = piratetm_vpn_server.office.id
  name      = each.value
}

resource "local_sensitive_file" "config" {
  for_each = piratetm_vpn_client.device

  content         = each.value.config
  filename        = "${path.module}/configs/${each.key}.conf"
  file_permission = "0600"
}
