# 01 — A single server

The smallest useful configuration: an SSH key and one Debian server with a public IPv4 address, in the location of the
country you choose. The tariff and the image are found by data sources, so the example keeps working when the catalog
changes.

```shell
export PIRATETM_TOKEN="tvp_..."   # Profile -> API tokens, a write token
terraform init
terraform apply
ssh root@$(terraform output -raw ip)
terraform destroy
```

| Variable | Default | |
|---|---|---|
| `country` | `FR` | Country of the location |
| `ssh_public_key_path` | `~/.ssh/id_ed25519.pub` | Your public key |

The server is billed by the hour while it exists; `terraform destroy` stops the billing.
