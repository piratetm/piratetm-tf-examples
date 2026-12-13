# Environments: dev, staging and prod from the same modules

A layout for running several environments ("stands") of one application:

```
modules/                   reusable building blocks
  project/                 a project per environment: network, SSH keys, admin access list
  web-service/             servers behind a load balancer, firewall, backups
  postgres/                managed PostgreSQL
  kubernetes/              managed Kubernetes
environments/
  bootstrap/               the S3 bucket and key the environments keep their state in
  dev/  staging/  prod/    one root module per environment, its own state
  cloud-init.yaml.tftpl    server bootstrap shared by the environments
```

Principles:

* **One project per environment.** Each environment gets its own `piratetm_project`: an isolated private network,
  its own limits, team and journal, and its spending visible separately — while one balance pays for all.
* **One state per environment.** Each directory is a root module with its own state file (`<env>/terraform.tfstate` in
  the state bucket), so a mistake in `dev` cannot touch `prod`, and access can be split per environment.
* **The same modules everywhere.** Environments differ only in sizes and settings: `dev` runs one small server and a
  single-node database, `staging` adds a small Kubernetes cluster, `prod` runs three servers behind two load balancer
  nodes, a three-node database with replicas, a highly available Kubernetes control plane, and daily backups.
* **No secrets in the repository.** The API token comes from `PIRATETM_TOKEN`, the state key from
  `AWS_ACCESS_KEY_ID`/`AWS_SECRET_ACCESS_KEY`; database passwords and kubeconfigs stay in the encrypted remote state.

## First run

```shell
export PIRATETM_TOKEN="tvp_..."

# 1. The state bucket (once).
cd environments/bootstrap
terraform init && terraform apply
terraform output -raw secret_access_key   # keep it in your password manager

# 2. An environment.
cd ../dev
cp backend.hcl.example backend.hcl        # fill in bucket and endpoint from the bootstrap outputs
export AWS_ACCESS_KEY_ID="$(terraform -chdir=../bootstrap output -raw access_key_id)"
export AWS_SECRET_ACCESS_KEY="$(terraform -chdir=../bootstrap output -raw secret_access_key)"
terraform init -backend-config=backend.hcl
terraform apply
```

Promote a change by applying it to `dev`, then `staging`, then `prod`. In CI, run `terraform plan` for every
environment on a pull request and `terraform apply` per environment after review, each job with its own token.

## Protecting production

* Add `lifecycle { prevent_destroy = true }` to the resources of `prod` you can never lose (the database), or wrap
  `prod` in a policy check in CI.
* Give the CI job of `prod` its own API token and keep it out of the other environments' jobs.
