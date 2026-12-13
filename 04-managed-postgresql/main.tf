# A highly available PostgreSQL cluster (one primary, two replicas, a pooler
# and HAProxy endpoints) and an application server in the same private
# network that gets the connection string through cloud-init.

data "piratetm_location" "here" {
  country = var.country
}

data "piratetm_tariff" "db" {
  service  = "databases"
  location = data.piratetm_location.here.id
  name     = var.db_tariff
}

resource "piratetm_database_cluster" "main" {
  name      = "app-db"
  engine    = "postgresql"
  tariff_id = data.piratetm_tariff.db.id
  location  = data.piratetm_location.here.id
  nodes     = var.db_nodes

  postgresql = {
    synchronous    = var.db_nodes > 1
    database_name  = "app"
    database_owner = "app"
    extensions     = ["pg_trgm", "pgcrypto"]
  }

  parameters = {
    max_connections = "200"
  }
}

data "piratetm_database_credentials" "main" {
  cluster_id = piratetm_database_cluster.main.id
}

locals {
  primary = one([for e in piratetm_database_cluster.main.endpoints : e if e.kind == "primary"])
}

data "piratetm_tariff" "app" {
  service    = "vps"
  location   = data.piratetm_location.here.id
  min_ram_mb = 2048
}

data "piratetm_image" "debian" {
  location  = data.piratetm_location.here.id
  tariff_id = data.piratetm_tariff.app.id
  family    = "debian"
}

resource "piratetm_vps" "app" {
  name      = "app-1"
  location  = data.piratetm_location.here.id
  tariff_id = data.piratetm_tariff.app.id
  image     = data.piratetm_image.debian.id

  # The application reads DATABASE_URL from /etc/app.env.
  user_data = <<-EOT
    #cloud-config
    write_files:
      - path: /etc/app.env
        permissions: "0600"
        content: |
          DATABASE_URL=postgresql://${data.piratetm_database_credentials.main.owner_username}:${data.piratetm_database_credentials.main.owner_password}@${local.primary.hosts[0]}:${local.primary.port}/app?sslmode=require
  EOT
}
