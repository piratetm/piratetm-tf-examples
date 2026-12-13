# Module `web-service`

Application servers without public addresses behind a managed load balancer:

* the load balancer terminates HTTPS for `hosts` with a certificate it issues and renews itself;
* a firewall group follows every server of the private network (`piratetm_firewall_placement`) and lets in `app_port`
  only from the private networks (the servers have no public address: the load balancer reaches them over the private
  network) and SSH only from the admin access list;
* `backups` > 0 adds a daily backup schedule to every server.

```terraform
module "web" {
  source = "../../modules/web-service"

  project_id    = module.project.project_id
  location      = module.project.location
  network_id    = module.project.network_id
  ssh_key_ids   = module.project.ssh_key_ids
  admin_list_id = module.project.admin_list_id

  name           = "shop"
  servers        = 3
  hosts          = ["shop.example.com"]
  balancer_nodes = 2
}
```

The servers ignore image changes (`ignore_changes = [image]`): a newer image in the catalog never reinstalls them.
Replace a server on purpose with `terraform apply -replace='module.web.piratetm_vps.app[0]'`.
