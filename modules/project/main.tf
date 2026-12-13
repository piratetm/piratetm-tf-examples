# The foundation of an environment: a project of its own (isolated network,
# limits, team and journal), the SSH keys, a private network for the
# application and the list of admin addresses firewalls refer to.

resource "piratetm_project" "this" {
  name        = var.name
  description = var.description
}

data "piratetm_location" "this" {
  country = var.country
  city    = var.city
}

resource "piratetm_ssh_key" "this" {
  for_each = var.ssh_public_keys

  project_id = piratetm_project.this.id
  name       = each.key
  public_key = each.value
}

resource "piratetm_network" "app" {
  project_id = piratetm_project.this.id
  name       = "app"
  location   = data.piratetm_location.this.id
}

resource "piratetm_access_list" "admins" {
  project_id  = piratetm_project.this.id
  name        = "admins"
  description = "Addresses allowed to administer ${var.name}"
  entries     = [for cidr in var.admin_cidrs : { kind = "cidr", value = cidr }]
}
