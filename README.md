# PirateTM Terraform examples

Examples of running [PirateTM](https://piratetm.com) cloud infrastructure as code with the
[`piratetm/piratetm`](https://github.com/piratetm/piratetm-tf-provider) Terraform provider — from a single server to
several environments built from shared modules. They work with Terraform ≥ 1.5 and OpenTofu.

| Example | What it builds |
|---|---|
| [01-single-server](01-single-server) | One server with your SSH key and a public address |
| [02-network-and-firewall](02-network-and-firewall) | Web and database servers on a private network, firewalls, an access list |
| [03-dns-and-public-ips](03-dns-and-public-ips) | Public addresses of two countries, a DNS zone and records |
| [04-managed-postgresql](04-managed-postgresql) | A highly available PostgreSQL cluster and an application server |
| [05-load-balanced-web](05-load-balanced-web) | Web servers behind a load balancer with HTTPS and DNS |
| [06-kubernetes](06-kubernetes) | A managed Kubernetes cluster with worker pools and the `kubernetes` provider |
| [07-s3-storage](07-s3-storage) | An S3 bucket with read-write and read-only keys |
| [08-vpn-access](08-vpn-access) | A WireGuard server with failover and device configurations |
| [09-import-existing](09-import-existing) | Bringing a server made by hand under Terraform |
| [modules](modules) + [environments](environments) | dev, staging and prod from shared modules, a project and a remote state per environment |

## Before you start

1. Issue a personal API token in the customer area: **Profile → API tokens** (a *write* token).
2. Export it: `export PIRATETM_TOKEN="tvp_..."`.
3. Top up the balance: resources are billed by the hour from the moment they run, and new ones need a few hours of
   balance.

Then, in an example's directory:

```shell
terraform init
terraform plan
terraform apply
terraform destroy   # when you are done: billing stops with it
```

## Conventions of these examples

* Tariffs, images and locations are looked up by data sources (`piratetm_tariff`, `piratetm_image`,
  `piratetm_location`), never hard-coded, so the examples keep working when the catalog changes.
* Secrets never live in the code: the API token comes from the environment; passwords, keys and kubeconfigs come out
  as sensitive outputs and live in the state — use an encrypted remote state for anything real (see `environments/`).
* Firewall rules are created before the servers join their group: a server's firewall drops whatever no rule allows.

## Validating

```shell
./scripts/validate.sh   # terraform fmt -check and terraform validate for every example
```

## License

[MIT](LICENSE).
