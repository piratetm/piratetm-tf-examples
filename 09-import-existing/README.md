# 09 — Importing what already exists

An `import` block brings a server made in the customer area under Terraform:

```shell
# put the server's id into main.tf (both places), then:
terraform plan -var location=fr-gravelines -var tariff_id=<id> -var image=<id>
terraform apply ...
```

The platform does not report a server's location, tariff and image back, so the configuration states them. After an
import, the first apply **adopts** these values: it neither replaces nor reinstalls the server. From then on they work
as usual — a new `tariff_id` resizes the server, a new `image` reinstalls it.

Every resource of the provider can be imported; ids of resources that belong to another one are joined with `/`
(`<group id>/<rule id>`, `<server id>/<disk key>`…). Prefix an id with `<project id>/` to import from another project.
`terraform plan -generate-config-out=generated.tf` writes a first draft of the configuration for you.
