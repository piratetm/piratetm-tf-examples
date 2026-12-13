# Module `project`

The foundation of an environment: a `piratetm_project` of its own, its SSH keys, a private network for the
application and the access list of the admin addresses.

```terraform
module "project" {
  source = "../../modules/project"

  name            = "prod"
  country         = "FR"
  ssh_public_keys = { ops = file("~/.ssh/ops.pub") }
  admin_cidrs     = ["203.0.113.0/24"]
}
```

| Output | |
|---|---|
| `project_id` | Pass it to the other modules |
| `location`, `country` | The location the environment works in |
| `network_id` | Private network of the application |
| `ssh_key_ids` | SSH keys of the servers |
| `admin_list_id` | Access list firewalls use for SSH |

An empty project is the only one that can be deleted: destroy the environment as a whole.
