# A web server and a database server on a private network of their own,
# each behind a firewall: the web server takes HTTP(S) from anyone, the
# database server only PostgreSQL from the web server, and SSH comes only from
# the admin addresses.

data "piratetm_location" "here" {
  country = var.country
}

data "piratetm_tariff" "small" {
  service    = "vps"
  location   = data.piratetm_location.here.id
  min_ram_mb = 2048
}

data "piratetm_image" "debian" {
  location  = data.piratetm_location.here.id
  tariff_id = data.piratetm_tariff.small.id
  family    = "debian"
}

resource "piratetm_ssh_key" "me" {
  name       = "network-example"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

resource "piratetm_network" "app" {
  name     = "app"
  location = data.piratetm_location.here.id
}

resource "piratetm_vps" "web" {
  name              = "web-1"
  location          = data.piratetm_location.here.id
  tariff_id         = data.piratetm_tariff.small.id
  image             = data.piratetm_image.debian.id
  ssh_key_ids       = [piratetm_ssh_key.me.id]
  network_id        = piratetm_network.app.id
  public_ip_country = var.country
}

resource "piratetm_vps" "db" {
  name        = "db-1"
  location    = data.piratetm_location.here.id
  tariff_id   = data.piratetm_tariff.small.id
  image       = data.piratetm_image.debian.id
  ssh_key_ids = [piratetm_ssh_key.me.id]
  network_id  = piratetm_network.app.id
}

# The admin addresses, kept in one list every rule refers to.
resource "piratetm_access_list" "admins" {
  name    = "admins"
  entries = [for cidr in var.admin_cidrs : { kind = "cidr", value = cidr }]
}

# ---- web firewall ----

resource "piratetm_firewall_group" "web" {
  name     = "web"
  location = data.piratetm_location.here.id
}

resource "piratetm_firewall_rule" "web_http" {
  group_id  = piratetm_firewall_group.web.id
  name      = "http"
  protocol  = "tcp"
  port_from = 80
}

resource "piratetm_firewall_rule" "web_https" {
  group_id  = piratetm_firewall_group.web.id
  name      = "https"
  protocol  = "tcp"
  port_from = 443
}

resource "piratetm_firewall_rule" "web_ssh" {
  group_id        = piratetm_firewall_group.web.id
  name            = "ssh"
  protocol        = "tcp"
  port_from       = 22
  access_list_ids = [piratetm_access_list.admins.id]
}

# Rules first, then the server: a server's firewall drops what no rule allows.
resource "piratetm_firewall_attachment" "web" {
  group_id = piratetm_firewall_group.web.id
  vps_id   = piratetm_vps.web.id

  depends_on = [piratetm_firewall_rule.web_http, piratetm_firewall_rule.web_https, piratetm_firewall_rule.web_ssh]
}

# ---- database firewall ----

resource "piratetm_firewall_group" "db" {
  name     = "db"
  location = data.piratetm_location.here.id
}

resource "piratetm_firewall_rule" "db_postgres" {
  group_id  = piratetm_firewall_group.db.id
  name      = "postgres-from-web"
  protocol  = "tcp"
  port_from = 5432
  addresses = ["${piratetm_vps.web.private_ipv4}/32"]
}

resource "piratetm_firewall_rule" "db_ssh" {
  group_id        = piratetm_firewall_group.db.id
  name            = "ssh"
  protocol        = "tcp"
  port_from       = 22
  access_list_ids = [piratetm_access_list.admins.id]
}

resource "piratetm_firewall_attachment" "db" {
  group_id = piratetm_firewall_group.db.id
  vps_id   = piratetm_vps.db.id

  depends_on = [piratetm_firewall_rule.db_postgres, piratetm_firewall_rule.db_ssh]
}
