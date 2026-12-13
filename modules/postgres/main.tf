# A managed PostgreSQL cluster with one database and its owner, synchronous
# replication when there are replicas.

data "piratetm_tariff" "db" {
  project_id = var.project_id
  service    = "databases"
  location   = var.location
  name       = var.tariff_name
}

resource "piratetm_database_cluster" "this" {
  project_id = var.project_id
  name       = var.name
  engine     = "postgresql"
  version    = var.version_number
  tariff_id  = data.piratetm_tariff.db.id
  location   = var.location
  network_id = var.network_id
  nodes      = var.nodes

  postgresql = {
    synchronous    = var.nodes > 1
    database_name  = var.database
    database_owner = var.database
  }

  parameters = var.parameters
}

data "piratetm_database_credentials" "this" {
  project_id = var.project_id
  cluster_id = piratetm_database_cluster.this.id
}

locals {
  primary = one([for e in piratetm_database_cluster.this.endpoints : e if e.kind == "primary"])
}
