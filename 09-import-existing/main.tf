# Bring a server made by hand in the customer area under Terraform, without
# touching it: an import block plus a resource that describes it.

# The id of the server: the number in its address in the customer area.
import {
  to = piratetm_vps.legacy
  id = "2384"
}

data "piratetm_vps" "legacy" {
  id = "2384"
}

resource "piratetm_vps" "legacy" {
  name      = data.piratetm_vps.legacy.name
  location  = var.location
  tariff_id = var.tariff_id
  image     = var.image
}
