# A managed Kubernetes cluster whose pools are sized by vCPU and memory
# rather than tariff ids.

data "piratetm_tariff" "control_plane" {
  project_id = var.project_id
  service    = "kubernetes"
  location   = var.location
  min_cpu    = 2
  min_ram_mb = 4096
}

data "piratetm_tariff" "pool" {
  for_each = var.pools

  project_id = var.project_id
  service    = "kubernetes"
  location   = var.location
  min_cpu    = each.value.min_cpu
  min_ram_mb = each.value.min_ram_mb
}

resource "piratetm_kubernetes_cluster" "this" {
  project_id = var.project_id
  name       = var.name
  location   = var.location
  network_id = var.network_id

  control_plane = {
    tariff_id = data.piratetm_tariff.control_plane.id
    count     = var.control_plane_nodes
  }

  pools = {
    for name, p in var.pools : name => {
      tariff_id = data.piratetm_tariff.pool[name].id
      count     = p.count
      labels    = p.labels
      taints    = p.taints != null ? toset(p.taints) : null
      cpu_share = p.cpu_share
    }
  }

  timeouts {
    create = "90m"
    update = "90m"
  }
}
