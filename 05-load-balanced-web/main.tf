# N web servers without public addresses behind a managed load balancer that
# terminates HTTPS (a Let's Encrypt certificate it renews itself) and
# publishes www.<domain> in the project's DNS zone.

data "piratetm_location" "here" {
  country = var.country
}

data "piratetm_tariff" "web" {
  service    = "vps"
  location   = data.piratetm_location.here.id
  min_ram_mb = 2048
}

data "piratetm_image" "debian" {
  location  = data.piratetm_location.here.id
  tariff_id = data.piratetm_tariff.web.id
  family    = "debian"
}

resource "piratetm_vps" "web" {
  count = var.servers

  name      = "web-${count.index + 1}"
  location  = data.piratetm_location.here.id
  tariff_id = data.piratetm_tariff.web.id
  image     = data.piratetm_image.debian.id
  cpu_share = 50

  user_data = <<-EOT
    #cloud-config
    packages: [nginx]
    runcmd:
      - echo "served by web-${count.index + 1}" > /var/www/html/index.html
  EOT
}

data "piratetm_tariff" "balancer" {
  service  = "balancers"
  location = data.piratetm_location.here.id
}

resource "piratetm_load_balancer" "edge" {
  name      = "edge"
  tariff_id = data.piratetm_tariff.balancer.id
  location  = data.piratetm_location.here.id
  nodes     = 2
}

resource "piratetm_load_balancer_upstream" "web" {
  load_balancer_id  = piratetm_load_balancer.edge.id
  name              = "web"
  algorithm         = "least_conn"
  health_check_path = "/"

  targets = [for s in piratetm_vps.web : {
    server_id = s.server_id
    port      = 80
  }]
}

resource "piratetm_load_balancer_route" "www" {
  load_balancer_id = piratetm_load_balancer.edge.id
  upstream_id      = piratetm_load_balancer_upstream.web.id
  name             = "www"
  hosts            = [var.domain, "www.${var.domain}"]
  manage_dns       = true
}
