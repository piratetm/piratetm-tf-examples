# The staging environment: its own project, the web service and its
# database and a Kubernetes cluster. Sizes are in terraform.tfvars and below; the
# modules are shared with the other environments.

module "project" {
  source = "../../modules/project"

  name            = "staging"
  description     = "Pre-production"
  country         = var.country
  ssh_public_keys = var.ssh_public_keys
  admin_cidrs     = var.admin_cidrs
}

module "database" {
  source = "../../modules/postgres"

  project_id = module.project.project_id
  location   = module.project.location
  network_id = module.project.network_id
  name       = "staging-db"
  nodes      = 1
}

module "web" {
  source = "../../modules/web-service"

  project_id    = module.project.project_id
  location      = module.project.location
  network_id    = module.project.network_id
  ssh_key_ids   = module.project.ssh_key_ids
  admin_list_id = module.project.admin_list_id

  name           = "web"
  servers        = 2
  min_ram_mb     = 2048
  cpu_share      = 50
  balancer_nodes = 1
  backups        = 3
  hosts          = ["staging.${var.domain}"]

  user_data = templatefile("${path.module}/../cloud-init.yaml.tftpl", {
    environment  = "staging"
    database_url = module.database.url
  })
}

module "kubernetes" {
  source = "../../modules/kubernetes"

  project_id          = module.project.project_id
  location            = module.project.location
  network_id          = module.project.network_id
  name                = "staging"
  control_plane_nodes = 1

  pools = {
    general = { min_cpu = 2, min_ram_mb = 4096, count = 2 }
  }
}
