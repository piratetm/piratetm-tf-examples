# The prod environment: its own project, the web service and its
# database and a Kubernetes cluster. Sizes are in terraform.tfvars and below; the
# modules are shared with the other environments.

module "project" {
  source = "../../modules/project"

  name            = "prod"
  description     = "Production"
  country         = var.country
  ssh_public_keys = var.ssh_public_keys
  admin_cidrs     = var.admin_cidrs
}

module "database" {
  source = "../../modules/postgres"

  project_id = module.project.project_id
  location   = module.project.location
  network_id = module.project.network_id
  name       = "prod-db"
  nodes      = 3
}

module "web" {
  source = "../../modules/web-service"

  project_id    = module.project.project_id
  location      = module.project.location
  network_id    = module.project.network_id
  ssh_key_ids   = module.project.ssh_key_ids
  admin_list_id = module.project.admin_list_id

  name           = "web"
  servers        = 3
  min_ram_mb     = 4096
  cpu_share      = 100
  balancer_nodes = 2
  backups        = 14
  hosts          = ["www.${var.domain}"]

  user_data = templatefile("${path.module}/../cloud-init.yaml.tftpl", {
    environment  = "prod"
    database_url = module.database.url
  })
}

module "kubernetes" {
  source = "../../modules/kubernetes"

  project_id          = module.project.project_id
  location            = module.project.location
  network_id          = module.project.network_id
  name                = "prod"
  control_plane_nodes = 3

  pools = {
    general = { min_cpu = 4, min_ram_mb = 8192, count = 3 }
    batch = {
      min_cpu    = 4
      min_ram_mb = 8192
      count      = 2
      cpu_share  = 50
      labels     = { workload = "batch" }
      taints     = ["workload=batch:NoSchedule"]
    }
  }
}
