# A managed Kubernetes cluster with two worker pools, its kubeconfig written
# to a local file, and a namespace made through the kubernetes provider.

data "piratetm_location" "here" {
  country = var.country
}

data "piratetm_tariff" "control_plane" {
  service    = "kubernetes"
  location   = data.piratetm_location.here.id
  min_cpu    = 2
  min_ram_mb = 4096
}

data "piratetm_tariff" "worker" {
  service    = "kubernetes"
  location   = data.piratetm_location.here.id
  min_cpu    = 4
  min_ram_mb = 8192
}

resource "piratetm_kubernetes_cluster" "main" {
  name     = "main"
  location = data.piratetm_location.here.id

  control_plane = {
    tariff_id = data.piratetm_tariff.control_plane.id
    count     = var.control_plane_nodes
  }

  pools = {
    general = {
      tariff_id = data.piratetm_tariff.worker.id
      count     = var.workers
      labels    = { "workload" = "general" }
    }
    batch = {
      tariff_id = data.piratetm_tariff.worker.id
      count     = 1
      cpu_share = 50
      labels    = { "workload" = "batch" }
      taints    = ["workload=batch:NoSchedule"]
    }
  }

  timeouts {
    create = "90m"
  }
}

resource "local_sensitive_file" "kubeconfig" {
  content         = piratetm_kubernetes_cluster.main.kubeconfig
  filename        = "${path.module}/kubeconfig.yaml"
  file_permission = "0600"
}

provider "kubernetes" {
  config_path = local_sensitive_file.kubeconfig.filename
}

resource "kubernetes_namespace_v1" "apps" {
  metadata {
    name = "apps"
  }
}
