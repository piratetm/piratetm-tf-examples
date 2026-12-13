# One Linux server with your SSH key and a public IPv4 address.

data "piratetm_location" "here" {
  country = var.country
}

# The cheapest VPS tariff with at least 1 vCPU and 2 GB of memory.
data "piratetm_tariff" "small" {
  service    = "vps"
  location   = data.piratetm_location.here.id
  min_ram_mb = 2048
}

# The newest Debian the tariff offers there.
data "piratetm_image" "debian" {
  location  = data.piratetm_location.here.id
  tariff_id = data.piratetm_tariff.small.id
  family    = "debian"
}

resource "piratetm_ssh_key" "me" {
  name       = "terraform-example"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

resource "piratetm_vps" "server" {
  name              = "example-1"
  location          = data.piratetm_location.here.id
  tariff_id         = data.piratetm_tariff.small.id
  image             = data.piratetm_image.debian.id
  ssh_key_ids       = [piratetm_ssh_key.me.id]
  public_ip_country = var.country
}
