# A server with two public addresses of different countries, and a DNS zone
# on the platform name servers with records pointing at them.

data "piratetm_location" "here" {
  country = var.country
}

data "piratetm_tariff" "small" {
  service    = "vps"
  location   = data.piratetm_location.here.id
  min_ram_mb = 2048
}

data "piratetm_image" "ubuntu" {
  location  = data.piratetm_location.here.id
  tariff_id = data.piratetm_tariff.small.id
  family    = "ubuntu"
}

resource "piratetm_vps" "web" {
  name              = "web-dns"
  location          = data.piratetm_location.here.id
  tariff_id         = data.piratetm_tariff.small.id
  image             = data.piratetm_image.ubuntu.id
  public_ip_country = var.country
}

# A second address, managed on its own: it can be added or removed without
# touching the server.
resource "piratetm_vps_public_ip" "second" {
  vps_id  = piratetm_vps.web.id
  country = var.extra_ip_country
}

resource "piratetm_dns_zone" "main" {
  name = var.domain
}

resource "piratetm_dns_record" "apex" {
  zone_id = piratetm_dns_zone.main.id
  name    = "@"
  type    = "A"
  values  = [piratetm_vps.web.ipv4_address]
}

resource "piratetm_dns_record" "www" {
  zone_id = piratetm_dns_zone.main.id
  name    = "www"
  type    = "CNAME"
  values  = ["${var.domain}."]
}

resource "piratetm_dns_record" "second" {
  zone_id = piratetm_dns_zone.main.id
  name    = lower(var.extra_ip_country)
  type    = "A"
  values  = [piratetm_vps_public_ip.second.address]
}

resource "piratetm_dns_record" "spf" {
  zone_id = piratetm_dns_zone.main.id
  name    = "@"
  type    = "TXT"
  values  = ["v=spf1 -all"]
}
