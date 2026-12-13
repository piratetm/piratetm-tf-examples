# A horizontally scaled web service: application servers without public
# addresses behind a managed load balancer that terminates HTTPS, a firewall
# that lets in only private traffic (and SSH from the admins), and optional
# daily backups.

data "piratetm_tariff" "server" {
  project_id = var.project_id
  service    = "vps"
  location   = var.location
  min_cpu    = var.min_cpu
  min_ram_mb = var.min_ram_mb
}

data "piratetm_image" "server" {
  project_id = var.project_id
  location   = var.location
  tariff_id  = data.piratetm_tariff.server.id
  family     = var.image_family
}

resource "piratetm_vps" "app" {
  count = var.servers

  project_id  = var.project_id
  name        = "${var.name}-${count.index + 1}"
  location    = var.location
  tariff_id   = data.piratetm_tariff.server.id
  image       = data.piratetm_image.server.id
  cpu_share   = var.cpu_share
  network_id  = var.network_id
  ssh_key_ids = var.ssh_key_ids
  user_data   = var.user_data

  lifecycle {
    # A newer image in the catalog must not reinstall running servers.
    ignore_changes = [image]
  }
}

resource "piratetm_vps_backup_policy" "app" {
  count = var.backups > 0 ? var.servers : 0

  project_id = var.project_id
  vps_id     = piratetm_vps.app[count.index].id
  every      = "daily"
  at         = format("%02d:30", 1 + count.index % 4)
  keep       = var.backups
}

# ---- load balancer ----

data "piratetm_tariff" "balancer" {
  project_id = var.project_id
  service    = "balancers"
  location   = var.location
}

resource "piratetm_load_balancer" "this" {
  project_id = var.project_id
  name       = "${var.name}-lb"
  tariff_id  = data.piratetm_tariff.balancer.id
  location   = var.location
  nodes      = var.balancer_nodes
}

resource "piratetm_load_balancer_upstream" "app" {
  project_id        = var.project_id
  load_balancer_id  = piratetm_load_balancer.this.id
  name              = var.name
  algorithm         = "least_conn"
  health_check_path = var.health_check_path

  targets = [for s in piratetm_vps.app : {
    server_id = s.server_id
    port      = var.app_port
  }]
}

resource "piratetm_load_balancer_route" "https" {
  project_id       = var.project_id
  load_balancer_id = piratetm_load_balancer.this.id
  upstream_id      = piratetm_load_balancer_upstream.app.id
  name             = var.name
  hosts            = var.hosts
  manage_dns       = var.manage_dns
}

# ---- firewall ----

resource "piratetm_firewall_group" "app" {
  project_id = var.project_id
  name       = var.name
  location   = var.location
}

# The servers have no public address: the load balancer reaches them over the
# private networks, and nothing else can.
resource "piratetm_firewall_rule" "from_balancer" {
  project_id = var.project_id
  group_id   = piratetm_firewall_group.app.id
  name       = "app-from-private-networks"
  protocol   = "tcp"
  port_from  = var.app_port
  addresses  = var.app_sources
}

resource "piratetm_firewall_rule" "ssh" {
  project_id      = var.project_id
  group_id        = piratetm_firewall_group.app.id
  name            = "ssh-from-admins"
  protocol        = "tcp"
  port_from       = 22
  access_list_ids = [var.admin_list_id]
}

# Every server on the network follows the group, the ones added later too.
resource "piratetm_firewall_placement" "app" {
  project_id  = var.project_id
  group_id    = piratetm_firewall_group.app.id
  network_ids = [var.network_id]

  depends_on = [piratetm_firewall_rule.from_balancer, piratetm_firewall_rule.ssh]
}
